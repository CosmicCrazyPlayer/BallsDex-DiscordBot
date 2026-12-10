#!/bin/bash
set -e

cd /app/admin_panel
mkdir -p staticfiles media

if [ ! -f admin_panel/settings/production.py ]; then
  cp admin_panel/settings/production.example.py admin_panel/settings/production.py
  echo "import os" >> admin_panel/settings/production.py
  echo "SECRET_KEY = os.environ.get('DJANGO_SECRET_KEY', 'fallback-secret-key-12345')" >> admin_panel/settings/production.py
  echo "ALLOWED_HOSTS = ['*']" >> admin_panel/settings/production.py
fi

export PYTHONPATH="/app:/app/admin_panel"
export DJANGO_SETTINGS_MODULE="admin_panel.settings.production"

python3 -m django collectstatic --noinput || true
python3 -m django migrate --noinput
python3 -m django createsuperuser --noinput || true
uvicorn admin_panel.asgi:application --host 0.0.0.0 --port ${PORT:-8000} &

cd /app
python3 -m ballsdex
