#!/bin/sh
source venv/bin/activate

# 使用 gunicorn 启动Flask应用
exec gunicorn -b :5000 --worker-class eventlet -w 3 --access-logfile - --error-logfile - flasky:app