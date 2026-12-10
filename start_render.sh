#!/bin/bash
export DJANGO_SETTINGS_MODULE=admin_panel.settings

python3 -m django migrate --noinput
python3 -m django createsuperuser --noinput || true
python3 -m django runserver 0.0.0.0:${PORT:-8000} &
python3 -m ballsdex

