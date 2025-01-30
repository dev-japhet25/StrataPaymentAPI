#!/bin/bash
# Entry script for Docker container

# Run Django-related commands only for the web service
if [ "$SERVICE_TYPE" = "web" ]; then
  # # Run Django makemigrations
   python manage.py makemigrations

  # # Run Django migrate
   python manage.py migrate --fake users
   python manage.py migrate --fake payment
   python manage.py migrate

  # Start the Django development server
  if [ "$ENVIRONMENT" = "local" ]; then
    exec python manage.py runserver 0.0.0.0:8000
  elif [ "$ENVIRONMENT" = "production" ] || [ "$ENVIRONMENT" = "staging" ]; then
    exec python manage.py collectstatic --noinput
    exec python manage.py runserver 0.0.0.0:80
  fi

# Run Celery worker for the celery service
elif [ "$SERVICE_TYPE" = "celery" ]; then
  exec celery -A stratr_payment worker -l info -Q $CELERY_DEFAULT_QUEUE

# Run Celery beat for the celery-beat service
elif [ "$SERVICE_TYPE" = "celery-beat" ]; then
  exec celery -A stratr_payment beat -l info

else
  echo "Unknown service type: $SERVICE_TYPE"
  exit 1
fi
