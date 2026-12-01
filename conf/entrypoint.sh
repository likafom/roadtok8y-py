#!/bin/bash
set -e

export RUNTIME_PORT="${PORT:-8080}"

exec gunicorn \
    --worker-class uvicorn.workers.UvicornWorker \
    main:app \
    --bind "0.0.0.0:${RUNTIME_PORT}"
