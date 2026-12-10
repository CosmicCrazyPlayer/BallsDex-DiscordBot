#!/bin/bash
set -e

cd /app/admin_panel
mkdir -p staticfiles media

cat << 'EOF' > /app/admin_panel/render_settings.py
import os
from admin_panel.settings import *

DEBUG = False
SECRET_KEY = os.environ.get("DJANGO_SECRET_KEY", "fallback-secret-key-1234567890")
ALLOWED_HOSTS = ["*"]
CSRF_TRUSTED_ORIGINS = ["https://*.onrender.com"]
EOF

export PYTHONPATH="/app:/app/admin_panel"
export DJANGO_SETTINGS_MODULE="render_settings"

python3 -m django collectstatic --noinput || true
python3 -m django migrate --noinput
python3 -m django createsuperuser --noinput || true
uvicorn admin_panel.asgi:application --host 0.0.0.0 --port ${PORT:-8000} &

cd /app
python3 -m ballsdex
