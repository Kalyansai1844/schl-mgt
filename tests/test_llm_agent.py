import pytest
from unittest.mock import MagicMock, patch
from backend.app.core.exceptions import LLMGenerationError
from backend.app.services.llm_agent import LLMAgent, clean_sql_output
from backend.app.core.config import settings


def test_clean_sql_output():
    """Verify that clean_sql_output strips markdown and trailing semicolons."""
    assert clean_sql_output("```sql\nSELECT * FROM test;\n```") == "SELECT * FROM test"
    assert clean_sql_output("```\nSELECT * FROM test;\n```") == "SELECT * FROM test"
    assert clean_sql_output("SELECT * FROM test;") == "SELECT * FROM test"
    assert clean_sql_output("   SELECT * FROM test;   ") == "SELECT * FROM test"


@patch("backend.app.services.llm_agent.genai.Client")
def test_llm_agent_init_openai(mock_genai):
    """Verify Gemini client initialization."""
    from pydantic import SecretStr
    original_key = settings.GEMINI_API_KEY
    settings.GEMINI_API_KEY = SecretStr("test-key")

    try:
        agent = LLMAgent()
        assert agent.model == "gemini-2.0-flash-exp"
        mock_genai.assert_called_once()
    finally:
        settings.GEMINI_API_KEY = original_key




@patch("backend.app.services.llm_agent.genai.Client")
def test_execute_completion_success(mock_genai):
    """Verify successful completions call with telemetry."""
    from pydantic import SecretStr
    original_key = settings.GEMINI_API_KEY
    settings.GEMINI_API_KEY = SecretStr("test-key")

    try:
        # Mock completion response
        mock_client = MagicMock()
        mock_genai.return_value = mock_client
        
        mock_response = MagicMock()
        mock_response.text = "SELECT * FROM test"
        
        mock_usage = MagicMock()
        mock_usage.prompt_token_count = 10
        mock_usage.candidates_token_count = 20
        mock_usage.total_token_count = 30
        mock_response.usage_metadata = mock_usage
        
        mock_client.models.generate_content.return_value = mock_response

        agent = LLMAgent()
        messages = [{"role": "user", "content": "test query"}]
        
        result = agent.generate_sql(messages)
        assert result == "SELECT * FROM test"
        mock_client.models.generate_content.assert_called_once()
    finally:
        settings.GEMINI_API_KEY = original_key


@patch("backend.app.services.llm_agent.genai.Client")
def test_execute_completion_api_error(mock_genai):
    """Verify API errors raise LLMGenerationError."""
    from pydantic import SecretStr
    from google.api_core.exceptions import ResourceExhausted
    original_key = settings.GEMINI_API_KEY
    settings.GEMINI_API_KEY = SecretStr("test-key")

    try:
        mock_client = MagicMock()
        mock_genai.return_value = mock_client
        
        error = ResourceExhausted("Rate limit exceeded")
        mock_client.models.generate_content.side_effect = error

        agent = LLMAgent()
        messages = [{"role": "user", "content": "test query"}]
        
        with pytest.raises(LLMGenerationError) as exc_info:
            agent.generate_sql(messages)
        
        assert "LLM communication failed" in str(exc_info.value)
    finally:
        settings.GEMINI_API_KEY = original_key
