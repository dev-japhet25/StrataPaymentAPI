import sentry_sdk
from celery import shared_task
from django.contrib.auth import get_user_model
from django.template.loader import get_template

from apps.shared.utils.email_client import SESEmailClient
from stratr_payment.logging import logger

User = get_user_model()


@shared_task
def send_verification_email(verification_code, template_name, user):
    try:
        user = User.objects.get(pk=user)

        context = {
            'user_fullname': user.full_name,
            'verification_code': verification_code,
            'user_email': user.email,
            'verification_url': f"https://app.mybusinesspay.com/verify-account/?email={user.email}&otp={verification_code}",
        }
        template = get_template(template_name)
        email_template = template.render(context)

        sender = f'Stratr Pay<okwesi73@gmail.com>'
        to_email = ["gyamfiowusu630@gmail.com"]
        subject = f'Verification Code for {user.full_name}'
        body_html = email_template
        body_text = f'Verification Code: {verification_code}'

        if to_email:
            email_client = SESEmailClient()
            response = email_client.send_email(
                sender=sender, recipients=to_email,
                subject=subject, body_html=body_html,
                body_text=body_text
            )
            logger.info(f"Email sent successfully {response}")
        else:
            logger.error('No email address provided.')

    except Exception as e:
        sentry_sdk.capture_exception(e)
        logger.error(f"Error sending verification email: {str(e)}")
        raise
