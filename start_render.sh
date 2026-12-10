#!/bin/bash
set -e

cd /app/admin_panel
mkdir -p staticfiles media

if [ ! -f admin_panel/settings/production.py ]; then
  cp admin_panel/settings/production.py.example admin_panel/settings/production.py
fi

export PYTHONPATH="/app:/app/admin_panel"
export DJANGO_SETTINGS_MODULE="admin_panel.settings.production"

python3 -m django collectstatic --noinput || true
python3 -m django migrate --noinput
python3 -m django createsuperuser --noinput || true
uvicorn admin_panel.asgi:application --host 0.0.0.0 --port ${PORT:-8000} &

cd /app
python3 -m ballsdex
