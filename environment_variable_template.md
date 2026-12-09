# PostgreSQL database connection URL
# Format: postgresql://<username>:<password>@<host>:<port>/<database_name>
DATABASE_URL=postgresql://qadam_user:change_me@localhost:5432/qadam_db

# Redis cache connection URL (optional; app uses in-memory fallback if unavailable)
REDIS_URL=redis://localhost:6379/0

# Backend API & environment settings
APP_ENV=development
API_HOST=127.0.0.1
API_PORT=8000

# Frontend API base URL (if configured via environment)
VITE_API_URL=http://127.0.0.1:8000