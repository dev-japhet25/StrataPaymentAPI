from __future__ import absolute_import, unicode_literals
import os
from celery import Celery

from stratr_payment.logging import logger

os.environ.setdefault('DJANGO_SETTINGS_MODULE', f"stratr_payment.settings.local")
app = Celery('stratr_payment')
app.config_from_object('django.conf:settings', namespace='CELERY')
app.autodiscover_tasks()



@app.task(bind=True, ignore_result=True)
def debug_task(self):
    logger.info(f'Request: {self.request!r}')