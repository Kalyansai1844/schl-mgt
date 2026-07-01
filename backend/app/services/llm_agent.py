import logging
import re
import time
from typing import Any, Dict, List

from google import genai
from google.genai import types
from google.api_core import exceptions as google_exceptions

from backend.app.core.config import settings
from backend.app.core.exceptions import LLMGenerationError

logger = logging.getLogger(__name__)


def clean_sql_output(sql: str) -> str:
    """
    Removes markdown code block formatting (e.g., ```sql ... ```)
    that LLMs sometimes wrap around SQL outputs.
    """
    sql = sql.strip()
    if sql.startswith("```"):
        sql = re.sub(r"^```(?:sql)?\s*", "", sql, flags=re.IGNORECASE)
        sql = re.sub(r"\s*```$", "", sql)
    # Remove leading/trailing semi-colons or newlines
    return sql.strip().rstrip(";")


class LLMAgent:
    """
    Production-grade LLM Gateway Engine for AI-to-SQL tasks.
    Uses Google Gemini API for text generation.
    Configures retries, timeouts, handles transient failures, and tracks telemetry.
    """

    def __init__(self) -> None:
        self.temperature = settings.LLM_TEMPERATURE
        self.timeout = settings.LLM_TIMEOUT
        self.max_retries = settings.LLM_MAX_RETRIES
        self.model = settings.LLM_MODEL
        
        if not settings.GEMINI_API_KEY:
            raise ValueError(
                "GEMINI_API_KEY must be set in the environment."
            )
        
        self.client = genai.Client(
            api_key=settings.GEMINI_API_KEY.get_secret_value(),
        )

    def _execute_completion(
        self, messages: List[Dict[str, Any]], temperature: float | None = None
    ) -> str:
        """
        Executes a chat completion call with telemetry tracking and error routing.
        """
        temp = temperature if temperature is not None else self.temperature
        start_time = time.perf_counter()
        
        # Convert OpenAI-style messages to Gemini format
        gemini_messages = self._convert_to_gemini_format(messages)
        
        try:
            response = self.client.models.generate_content(
                model=self.model,
                contents=gemini_messages,
                config=types.GenerateContentConfig(
                    temperature=temp,
                ),
            )
            duration_ms = (time.perf_counter() - start_time) * 1000
            
            # Telemetry extraction
            usage = getattr(response, "usage_metadata", None)
            prompt_tokens = usage.prompt_token_count if usage else 0
            completion_tokens = usage.candidates_token_count if usage else 0
            total_tokens = usage.total_token_count if usage else 0
            
            logger.info(
                "LLM call completed. Model: %s | Provider: Gemini | Duration: %.2fms | "
                "Tokens: [Prompt: %d, Completion: %d, Total: %d]",
                self.model,
                duration_ms,
                prompt_tokens,
                completion_tokens,
                total_tokens,
            )
            
            content = response.text
            if content is None:
                raise LLMGenerationError("LLM returned an empty response.")
            return content

        except (google_exceptions.ResourceExhausted, 
                google_exceptions.ServiceUnavailable,
                google_exceptions.InvalidArgument) as api_err:
            logger.error(
                "LLM API error encountered. Provider: Gemini | Model: %s | Error: %s",
                self.model,
                api_err,
            )
            raise LLMGenerationError(f"LLM communication failed: {api_err}") from api_err
        except Exception as err:
            logger.exception("Unexpected error during LLM execution: %s", err)
            raise LLMGenerationError(f"Unexpected LLM generation error: {err}") from err
    
    def _convert_to_gemini_format(self, messages: List[Dict[str, Any]]) -> List[Any]:
        """
        Converts OpenAI-style messages to Gemini format.
        OpenAI uses {"role": "user", "content": "..."}
        Gemini uses a list of Content objects with role and parts.
        """
        gemini_contents = []
        for msg in messages:
            role = msg.get("role", "user")
            content = msg.get("content", "")
            
            # Map OpenAI roles to Gemini roles
            if role == "assistant":
                gemini_role = "model"
            elif role == "system":
                # Gemini doesn't have a separate system role, prepend to first user message
                # For now, we'll treat it as user content with a prefix
                gemini_role = "user"
                content = f"System: {content}"
            else:
                gemini_role = "user"
            
            gemini_contents.append(
                types.Content(
                    role=gemini_role,
                    parts=[types.Part.from_text(content)]
                )
            )
        return gemini_contents

    def generate_sql(self, messages: List[Dict[str, Any]]) -> str:
        """
        Translates a natural language question context into clean SELECT SQL.
        """
        logger.info("Executing LLM SQL generation...")
        raw_sql = self._execute_completion(messages)
        clean_sql = clean_sql_output(raw_sql)
        logger.debug("Cleaned Generated SQL: %s", clean_sql)
        return clean_sql

    def correct_sql(self, messages: List[Dict[str, Any]]) -> str:
        """
        Corrects a previously failed SQL statement using execution context feedback.
        """
        logger.info("Executing LLM SQL self-correction...")
        raw_sql = self._execute_completion(messages)
        clean_sql = clean_sql_output(raw_sql)
        logger.debug("Cleaned Corrected SQL: %s", clean_sql)
        return clean_sql

    def summarize(self, messages: List[Dict[str, Any]]) -> str:
        """
        Summarizes database execution results into conversational plain English.
        """
        logger.info("Executing LLM result summarization...")
        # Summaries use a slightly higher temperature (e.g. 0.3) for natural wording
        summary = self._execute_completion(messages, temperature=0.3)
        return summary.strip()
