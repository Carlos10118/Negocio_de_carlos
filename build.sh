#!/usr/bin/env bash
# exit on error
set -o errexit

pip install -r requirements.txt

python manage.py collectstatic --no-input
python manage.py migrate

# Crea el superusuario usando las variables de entorno de Render
python manage.py createsuperuser --no-input || true
