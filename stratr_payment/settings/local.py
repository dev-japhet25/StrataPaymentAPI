from datetime import timedelta

from stratr_payment.settings.base import *

DEBUG = env('DEBUG', cast=bool)
# ALLOWED_HOSTS = env('ALLOWED_HOSTS', default='*', cast=Csv())
ALLOWED_HOSTS = ["*"]
ENVIRONMENT = env('ENVIRONMENT')
SIMPLE_JWT = {
    'ACCESS_TOKEN_LIFETIME': timedelta(days=30),
    'SLIDING_TOKEN_REFRESH_LIFETIME': timedelta(days=7),
    'SLIDING_TOKEN_LIFETIME': timedelta(days=120),
}
CORS_ALLOWED_ORIGINS = [
    "http://localhost:3000"
]

#Authentication backend
AUTHENTICATION_BACKENDS = [
    'django.contrib.auth.backends.ModelBackend',  # Default backend
]
# AWS S3 configuration
AWS_ACCESS_KEY_ID = "AKIAY4RLILZXVD6FEBEB"
AWS_SECRET_ACCESS_KEY ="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"
AWS_S3_REGION_NAME = "us-east-1"
CSRF_TRUSTED_ORIGINS = [
    "http://*",
    "https://*"
]

# extra static and media file settings.
AWS_STORAGE_BUCKET_NAME = "iyfconnect-backend-local"
AWS_S3_CUSTOM_DOMAIN = "iyfconnect-backend-local.s3.amazonaws.com"
STATIC_URL = f'https://{AWS_S3_CUSTOM_DOMAIN}/static/'
MEDIA_URL = f'https://{AWS_S3_CUSTOM_DOMAIN}/media/'


CHANNEL_LAYERS = {
    'default': {
        'BACKEND': 'channels_redis.core.RedisChannelLayer',
        'CONFIG': {
            'hosts': [{
                'address': (env('REDIS_HOST'), int(env('REDIS_PORT', default=6379))),
                'db': 0,
            }],
            'capacity': 1500,
            'expiry': 5
        },
    },
}
SWAGGER_SETTINGS = {
    'SECURITY_DEFINITIONS': {
        'Bearer': {
            'type': 'apiKey',
            'name': 'Authorization',
            'in': 'header'
        }
    },
    'SECURITY_REQUIREMENTS': [
        {'Bearer': []}
    ],
    'USE_SESSION_AUTH': False,
    'JSON_EDITOR': True,
    'SHOW_REQUEST_HEADERS': True,
}