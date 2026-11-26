import sentry_sdk
from celery import signals
from decouple import config as env
from django.contrib.auth import get_user_model

User = get_user_model()
