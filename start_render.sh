#!/bin/bash
set -e

cd /app/admin_panel
mkdir -p staticfiles media
export PYTHONPATH="/app:/app/admin_panel"
export DJANGO_SETTINGS_MODULE="admin_panel.settings"

python3 -m django migrate --noinput
python3 -m django createsuperuser --noinput || true
uvicorn admin_panel.asgi:application --host 0.0.0.0 --port ${PORT:-8000} &

cd /app
rm -f /app/config.toml
python3 -m ballsdex || true
sed -i "s/token = \"\"/token = \"${BALLSDEXBOT_TOKEN}\"/g" /app/config.toml

python3 -m ballsdex
