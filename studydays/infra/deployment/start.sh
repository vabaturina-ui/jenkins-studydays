#!/bin/sh
set -eu
nginx
while [ ! -f /release/current/app.py ]; do sleep 2; done
cd /release/current
exec gunicorn --reload --workers 2 --bind 127.0.0.1:8000 app:app
