#!/bin/bash
python3 -m django migrate --noinput
python3 -m django runserver 0.0.0.0:${PORT:-8000} &
python3 -m django startbot
