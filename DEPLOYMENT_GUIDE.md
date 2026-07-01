# DEPLOYMENT_GUIDE.md
## AI School Fee Management Assistant — Production Deployment Guide

---

## Prerequisites

| Requirement | Minimum | Recommended |
|-------------|---------|-------------|
| OS | Ubuntu 20.04 / Windows Server 2019 | Ubuntu 22.04 LTS |
| RAM | 2 GB | 4 GB |
| CPU | 2 cores | 4 cores |
| Disk | 10 GB | 20 GB |
| Docker | 24.x | 27.x |
| Docker Compose | 2.x | 2.x |
| MySQL | 8.0 (external) | 8.0 (existing school DB) |
| Python | Not needed on host | Not needed on host |

---

## Step 1 — Clone and Configure

```bash
# Clone the repository
git clone https://github.com/your-org/school-fee-management.git
cd school-fee-management

# Create your environment file
cp .env.example .env
```

Edit `.env` with your values:

```ini
# System
PROJECT_NAME="AI School Assistant"
ENVIRONMENT="production"
LOG_LEVEL="INFO"

# Security — generate a strong random key
FASTAPI_API_KEY="your-strong-random-key-here"

# OpenAI
OPENAI_API_KEY="sk-proj-your-openai-key-here"
OPENAI_API_TYPE="openai"

# Database — point to your existing MySQL server
MYSQL_HOST="your-mysql-host-or-ip"
MYSQL_PORT=3306
MYSQL_USER="school_readonly_user"
MYSQL_PASSWORD="your-db-password"
MYSQL_DATABASE="school_fee_management"

# Pool — adjust based on expected concurrent users
DB_POOL_SIZE=20
DB_MAX_OVERFLOW=10
DB_POOL_RECYCLE=3600
DB_QUERY_TIMEOUT=5.0

# LLM
LLM_MODEL="gpt-4o-mini"
LLM_TEMPERATURE=0.0
LLM_TIMEOUT=15.0
LLM_MAX_RETRIES=3
```

**Security note:** Verify `.env` is in `.gitignore` before committing anything.

---

## Step 2 — Database Setup

### Option A: Use existing MySQL database
If your school already has the `school_fee_management` database running, skip this step.

### Option B: Fresh database with seed schema
```bash
# Connect to your MySQL server
mysql -h your-mysql-host -u root -p

# Create database and user
CREATE DATABASE school_fee_management CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

# Create a read-only user (RECOMMENDED — principle of least privilege)
CREATE USER 'school_readonly'@'%' IDENTIFIED BY 'strong-password-here';
GRANT SELECT ON school_fee_management.* TO 'school_readonly'@'%';
FLUSH PRIVILEGES;
EXIT;

# Load schema
mysql -h your-mysql-host -u root -p school_fee_management < school_fee_management.sql
```

---

## Step 3 — Build and Start

```bash
# Build images (first time takes 3-5 minutes)
docker compose build

# Start all services in background
docker compose up -d

# Verify both containers are running and healthy
docker compose ps
```

Expected output:
```
NAME                         STATUS
school_assistant_backend     running (healthy)
school_assistant_frontend    running (healthy)
```

---

## Step 4 — Verify Deployment

```bash
# Check backend health
curl http://localhost:8000/health

# Expected:
# {"status":"healthy","database":"connected","service":"AI School Assistant",...}

# Check readiness probe
curl http://localhost:8000/ready
# Should return 200 {"status":"ready","database":"connected"}

# Check liveness probe
curl http://localhost:8000/live
# Should return 200 {"status":"alive","uptime_seconds":...}
```

Open frontend in browser: `http://your-server-ip:8501`

![Deployment Verification Screenshot](docs/assets/deployment_verification.png)
*Figure 2: Successfully deployed Streamlit frontend user interface.*

---

## Step 5 — Test a Query

```bash
curl -X POST http://localhost:8000/api/v1/chat/query \
  -H "Content-Type: application/json" \
  -H "X-API-Key: your-strong-random-key-here" \
  -d '{"query": "How many students are currently enrolled?"}'
```

Expected: HTTP 200 with JSON response containing `summary`, `columns`, `rows`.

---

## Azure OpenAI (Optional)

To use Azure OpenAI instead of OpenAI directly, update `.env`:

```ini
OPENAI_API_TYPE="azure"
AZURE_OPENAI_API_KEY="your-azure-openai-key"
AZURE_OPENAI_ENDPOINT="https://your-resource.openai.azure.com/"
AZURE_OPENAI_API_VERSION="2024-02-15-preview"
AZURE_OPENAI_DEPLOYMENT_NAME="your-gpt4o-mini-deployment"
```

No code changes required — the `LLMAgent` switches clients based on `OPENAI_API_TYPE`.

---

## Useful Operations Commands

### View real-time logs
```bash
# Both services
docker compose logs -f

# Backend only
docker compose logs -f backend

# Last 100 lines
docker compose logs --tail=100 backend
```

### Restart a service
```bash
docker compose restart backend
docker compose restart frontend
```

### Stop everything
```bash
docker compose down
```

### Update to new version
```bash
git pull origin main
docker compose build
docker compose up -d
```

### Invalidate schema cache (after DB schema changes)
```bash
# Restart backend — the LRU cache is cleared on process restart
docker compose restart backend
```

---

## Health Probe Configuration for Kubernetes

If deploying on Kubernetes instead of Docker Compose:

```yaml
livenessProbe:
  httpGet:
    path: /live
    port: 8000
  initialDelaySeconds: 20
  periodSeconds: 30
  timeoutSeconds: 10
  failureThreshold: 3

readinessProbe:
  httpGet:
    path: /ready
    port: 8000
  initialDelaySeconds: 15
  periodSeconds: 10
  timeoutSeconds: 5
  failureThreshold: 5
```

---

## Troubleshooting

### Backend not starting
```bash
docker compose logs backend | head -50
```
Look for: `[FATAL] Configuration Error` — missing env vars in `.env`.

### Database connection refused
- Verify `MYSQL_HOST` is reachable from inside Docker (`host.docker.internal` on Windows/Mac local, actual IP on Linux)
- Check `MYSQL_PORT` (default 3306)
- Verify MySQL user has SELECT privileges
- Check MySQL's `bind-address` allows external connections

### 401 Unauthorized
- Verify `FASTAPI_API_KEY` in `.env` matches the `X-API-Key` header in requests
- Verify frontend env var `FASTAPI_API_KEY` matches the backend key

### Slow responses
- First request is always slow (LLM cold path, schema reflection)
- Second identical request should be < 1ms (cache)
- If all requests are slow: check `MYSQL_HOST` latency, check OpenAI API status

### Frontend can't reach backend
- Verify `BACKEND_URL=http://backend:8000` in the frontend container
- Check Docker Compose network: `docker network ls`

---

## Security Checklist Before Going Live

- [ ] Strong random `FASTAPI_API_KEY` (at least 32 characters)
- [ ] `.env` is in `.gitignore` — never committed
- [ ] MySQL user has **SELECT only** permissions (not root)
- [ ] `ENVIRONMENT=production` is set in `.env`
- [ ] OpenAPI docs are disabled in production (automatic when `is_production=True`)
- [ ] HTTPS termination configured at reverse proxy (Nginx / Cloudflare)
- [ ] Firewall: port 8000 NOT exposed publicly (only 8501 or via Nginx)
- [ ] Docker resource limits reviewed and set in `docker-compose.yml`

---

## Recommended Production Architecture

```
Internet
    │
    ▼
Nginx / Cloudflare (HTTPS termination, rate limiting layer 1)
    │
    ├──► :443 → :8501  Streamlit Frontend
    │
    └──► :443/api → :8000  FastAPI Backend
                                │
                                ▼
                          MySQL (existing school DB)
                          ─ read-only credentials ─
```

---

## Backup & Recovery

### What needs backup
- **Database:** your MySQL `school_fee_management` database (use your existing backup strategy)
- **Configuration:** `.env` file (store in a secret manager like AWS Secrets Manager, Azure Key Vault, or 1Password)

### What does NOT need backup
- Container images (rebuilt from source)
- In-memory cache (repopulated on first request)
- Conversation history (in-memory, acceptable loss on restart)

### Recovery steps
```bash
# On new server:
git clone https://github.com/your-org/school-fee-management.git
cd school-fee-management
# Restore .env from secret manager
docker compose up -d
```

Total recovery time: < 10 minutes.

---

## Cost Estimation

| Component | Monthly Cost (500 questions/day) |
|-----------|----------------------------------|
| OpenAI gpt-4o-mini (~500 tokens avg) | ~$3.00 |
| Cache savings (~40% hit rate) | -$1.20 |
| Docker server (2 CPU, 4GB RAM) | $10–$20 |
| MySQL (existing) | $0 (already running) |
| **Total** | **~$12–$22/month** |

*At 1000 questions/day: ~$20–$35/month*

---

## Scaling Strategy

| Users / Day | Configuration |
|-------------|--------------|
| < 200 | Current setup (single node, 2 uvicorn workers) |
| 200–1000 | Increase `--workers 4` in backend Dockerfile CMD |
| 1000–5000 | Add Redis for cache + rate limiting; horizontal scale backend |
| 5000+ | Kubernetes deployment, multiple replicas, Redis cluster |
