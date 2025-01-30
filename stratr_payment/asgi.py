import os

from django.core.asgi import get_asgi_application

os.environ.setdefault(
    'DJANGO_SETTINGS_MODULE', 
    f'stratr_payment.settings.{os.environ["ENVIRONMENT"]}'
)

application = get_asgi_application()
