#!/usr/bin/env bash
# Build script cho Render
set -o errexit

pip install -r requirements.txt

python manage.py collectstatic --noinput
python manage.py migrate --noinput
# Tạo bảng cache cho DatabaseCache (idempotent, chạy lại không lỗi)
python manage.py createcachetable
