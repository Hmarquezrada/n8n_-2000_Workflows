# Use Python 3.9 slim image
FROM python:3.9.23-slim

# Set environment variables
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1

# Set work directory
WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    gcc \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements first for better caching
COPY requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy application code
COPY . .

# Create directories and copy workflows
RUN mkdir -p /app/workflows /app/database && \
    cp -r workflows/* /app/workflows/ 2>/dev/null || true

# Pre-index workflows during build for faster startup
RUN echo "🚀 Pre-indexing workflows during build..." && \
    python -c "import sys; sys.path.append('/app'); from workflow_db import WorkflowDatabase; import os; os.makedirs('database', exist_ok=True); db = WorkflowDatabase('database/workflows.db'); stats = db.index_all_workflows(force_reindex=True); print(f'✅ Indexed {stats[\"processed\"]} workflows')" && \
    echo "✅ Workflows pre-indexed successfully!"

# Create startup script
RUN echo '#!/bin/bash\n\
echo "🚀 Starting N8N Workflows (pre-indexed)..."\n\
echo "✅ Database ready with $(ls workflows/ | wc -l) workflows"\n\
echo "🌐 Starting server..."\n\
exec python run.py --host 0.0.0.0 --port 8000' > /app/start.sh && \
    chmod +x /app/start.sh

# Create non-root user for security
RUN adduser --disabled-password --gecos '' appuser && \
    chown -R appuser:appuser /app
USER appuser

# Expose port
EXPOSE 8000

# Health check
HEALTHCHECK --interval=30s --timeout=30s --start-period=10s --retries=3 \
    CMD curl -f http://localhost:8000/health || exit 1

# Run the initialization and application
ENTRYPOINT ["/app/start.sh"]
