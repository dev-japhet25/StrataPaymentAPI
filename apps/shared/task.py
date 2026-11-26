# import asyncio
# import traceback
# from datetime import datetime
# from decimal import Decimal
# from io import BytesIO, StringIO
# from typing import Dict, List, Optional, Union
#
# import pandas as pd
# from celery import shared_task
# from django.conf import settings
# from django.contrib.auth import get_user_model
# from django.db import transaction, utils as django_db_utils
# from django.db.models import DecimalField, Max, OuterRef, Subquery, Sum
# from django.template.loader import get_template
# from django.utils import timezone
#
# from apps.communication.service import SMSService
# from apps.organizations.models import Branch, Organization, OrganizationUser
# from apps.shared.models import CustomType
# from apps.shared.utils.email_client import SESEmailClient
# from apps.shared.utils.s3_upload import upload_to_s3
# from apps.shareholders.models import Dividend, ShareHistory, Shareholder, ShareholderPayout
# from apps.shareholders.serializers.shareholders import SingleShareholderSerializer
# from sharedirect.celery import app
# from sharedirect.logging import logger
#
# User = get_user_model()
#
#
# @app.task(bind=True)
# def print_statement(self) -> None:
#     print("Scheduled task executed")
#
#
# @shared_task
# def send_verification_email(verification_code, template_name, user):
#     try:
#         user = User.objects.get(pk=user)
#         organization_user = OrganizationUser.objects.get(user=user)
#         email = CustomType.objects.filter(is_active=True, is_default=True, category_name='default_email').first()
#         organization_domain = (
#             CustomType.objects.filter(
#                 is_hidden=True,
#                 organization=organization_user.organization,
#                 category_name='organization_domain'
#             )
#             .order_by('-date_created')
#             .first()
#         )
#         organization_domain = organization_domain.name if organization_domain else 'sharedirect360.com'
#         if settings.ENVIRONMENT == "local":
#             full_domain = "localhost:8000"
#         else:
#             subdomain = "staging" if settings.ENVIRONMENT == "staging" else "app"
#             full_domain = f"{subdomain}.{organization_domain}"
#         context = {
#             'user_fullname': user.get_full_name(),
#             'verification_code': verification_code,
#             'user_email': user.email,
#             'domain': full_domain,
#         }
#         logger.info(context)
#         template = get_template(template_name)
#         email_template = template.render(context)
#
#         sender = f'{organization_user.organization.name} <{email.name or "no-reply@sharedirect.com"}>'
#         to_email = [user.email]
#         subject = f'Verification Code for {user.get_full_name()}'
#         body_html = email_template
#         body_text = f'Verification Code: {verification_code}'
#
#         if to_email:
#             email_client = SESEmailClient()
#             response = email_client.send_email(
#                 sender=sender, recipients=to_email,
#                 subject=subject, body_html=body_html,
#                 body_text=body_text
#             )
#             print('Email sent! Response:', response)
#         else:
#             print('No email address provided.')
#     except Exception as e:
#         print(traceback.format_exc())
#
#
# @shared_task
# @transaction.atomic
# def create_dividend_draft(dividend_id: int) -> None:
#     try:
#         with transaction.atomic():
#             dividend = Dividend.objects.select_for_update().get(id=dividend_id)
#
#             last_dates = (
#                 ShareHistory.objects.filter(
#                     shareholder=OuterRef('pk'),
#                     date_created__date__lte=dividend.qualify_date
#                 )
#                 .values('shareholder')
#                 .annotate(max_date=Max('date_created'))
#                 .values('max_date')
#             )
#
#             qualified_shareholders = (
#                 Shareholder.objects.filter(
#                     organization=dividend.organization,
#                     is_active=True
#                 )
#                 .annotate(max_history_date=Subquery(last_dates))
#                 .filter(max_history_date__isnull=False)
#                 .annotate(
#                     last_current_value=Subquery(
#                         ShareHistory.objects.filter(
#                             shareholder=OuterRef('pk'),
#                             date_created=OuterRef('max_history_date')
#                         ).values('current_value')[:1],
#                         output_field=DecimalField()
#                     )
#                 )
#             )
#
#             total_shares = qualified_shareholders.aggregate(
#                 total=Sum('last_current_value')
#             )['total'] or Decimal('0.00')
#
#             if total_shares <= 0:
#                 return
#
#             principal_amount = dividend.principal_amount
#             tax_percentage = dividend.tax_percentage
#             current_date = timezone.now().date()
#
#             payouts = []
#             for shareholder in qualified_shareholders:
#                 current_shares = shareholder.last_current_value
#                 share_ratio = current_shares / total_shares if total_shares else Decimal('0.00')
#                 gross_amount = principal_amount * share_ratio
#                 tax_deduction = gross_amount * (tax_percentage / Decimal('100'))
#                 net_amount = gross_amount - tax_deduction
#
#                 payouts.append(ShareholderPayout(
#                     shareholder=shareholder,
#                     dividend=dividend,
#                     amount=net_amount,
#                     tax_deduction=tax_deduction,
#                     date=current_date,
#                     current_shares=current_shares,
#                     status='pending_approval'
#                 ))
#
#             ShareholderPayout.objects.bulk_create(payouts)
#
#             dividend.status = 'pending_approval'
#             dividend.save()
#             # TODO: SEND EMAIL NOTIFICATION
#
#     except Exception as e:
#         # Ensure the transaction is rolled back
#         transaction.rollback()
#         dividend.status = 'pending_approval'
#         dividend.save()
#         logger.error(f"Error processing dividend distribution: {str(e)}")
#         # TODO: SEND EMAIL NOTIFICATION
#         raise
#
#
# @shared_task
# def publish_dividend(dividend_id: int) -> None:
#     try:
#         dividend = Dividend.objects.get(id=dividend_id)
#         payouts = ShareholderPayout.objects.filter(
#             dividend=dividend,
#             status='pending_approval'
#         )
#         logger.info(f"Found {payouts.count()} pending payouts for dividend {dividend.id}.")
#
#         shareholder_payout_details = {
#             payout.shareholder.id: {
#                 'net_amount': payout.amount,
#                 'gross_amount': payout.amount + payout.tax_deduction,
#                 'tax_deduction': payout.tax_deduction,
#             }
#             for payout in payouts
#         }
#
#         # Mark all payouts as complete
#         payouts.update(status='complete')
#
#         # Mark dividend as complete
#         dividend.status = 'complete'
#         dividend.save()
#
#         # Handle SMS notifications if enabled
#         if dividend.auto_send_notification and dividend.message_template:
#             send_notifications_for_dividend(dividend, shareholder_payout_details)
#
#         # TODO: ADD EMAIL NOTIFICATIONS FOR SUCCESSFUL PUBLISH
#     except Exception as e:
#         # Rollback is handled automatically by @transaction.atomic
#         dividend = Dividend.objects.get(id=dividend_id)
#         dividend.status = 'pending_approval'
#         dividend.save()
#
#         logger.error(f"Error processing dividend distribution: {str(e)}")
#         # TODO: SEND EMAIL NOTIFICATION FOR FAILURE
#         raise
#
#
# def send_notifications_for_dividend(dividend, shareholder_payout_details):
#     message_template_id = dividend.message_template.id
#     sender_id = dividend.message_template.sender_id
#     organization = dividend.organization
#
#     logger.info(f"Sending SMS notifications for dividend {dividend.id} using message template {message_template_id}.")
#
#     async def send_all_messages():
#         async def prepare_and_send(shareholder_id, payout):
#             extra_context = {
#                 'amount': f"{payout['net_amount']:,.2f}",
#                 'gross_amount': f"{payout['gross_amount']:,.2f}",
#                 'tax_deduction': f"{payout['tax_deduction']:,.2f}",
#                 'financial_year': dividend.financial_year,
#                 'qualify_date': dividend.qualify_date.strftime('%d %B, %Y'),
#             }
#             logger.info(f"Preparing SMS for shareholder {shareholder_id} with context {extra_context}.")
#             await SMSService.send_individual_message(
#                 recipient_id=shareholder_id,
#                 message_template_id=message_template_id,
#                 extra_context=extra_context,
#                 sender_id=sender_id,
#                 organization=organization
#             )
#
#         await asyncio.gather(
#             *(prepare_and_send(shareholder_id, payout) for shareholder_id, payout in shareholder_payout_details.items())
#         )
#
#     loop = asyncio.new_event_loop()
#     asyncio.set_event_loop(loop)
#     try:
#         loop.run_until_complete(send_all_messages())
#     finally:
#         loop.close()
#
#     logger.info(f"Queued {len(shareholder_payout_details)} SMS notifications for dividend {dividend.id}.")
#
#
# @shared_task
# def send_messages_async(
#         recipients: Union[List[int], str],
#         message: Optional[str] = None,
#         message_template_id: Optional[int] = None,
#         extra_context: Optional[Dict] = None,
#         sender_id: Optional[str] = None,
#         organization_id: Optional[int] = None
# ):
#     try:
#         organization = Organization.objects.get(id=organization_id, is_active=True)
#
#         asyncio.run(
#             SMSService.send_bulk_messages(
#                 recipients=recipients,
#                 organization=organization,
#                 message=message,
#                 message_template_id=message_template_id,
#                 extra_context=extra_context,
#                 sender_id=sender_id,
#             )
#         )
#     except Exception as e:
#         logger.error(f"Error in send_messages_async task: {str(e)}")
#         raise
#
# @shared_task
# def process_dividend_payout_export(dividend_id, user):
#     try:
#         dividend = Dividend.objects.get(pk=dividend_id, is_active=True)
#         payouts = ShareholderPayout.objects.filter(dividend=dividend)
#         user = User.objects.get(pk=user)
#         email = CustomType.objects.filter(is_active=True, is_default=True, category_name='default_email').first()
#         organization_user = OrganizationUser.objects.get(user=user)
#
#         export_data = []
#         for payout in payouts:
#             export_data.append({
#                 'Shareholder Name': f"{payout.shareholder.first_name} {payout.shareholder.last_name}",
#                 'Phone Number': payout.shareholder.phone_number,
#                 'Financial Year': dividend.financial_year,
#                 'Branch': payout.shareholder.branch.name,
#                 'Amount (GHS)': payout.amount,
#                 'Tax Deduction (GHS)': payout.tax_deduction,
#                 'Payout Date': payout.date.strftime("%d-%m-%Y") if payout.date else '',
#                 'Status': payout.status,
#                 'Created On': payout.date_created.strftime("%d-%m-%Y %H:%M:%S")
#             })
#
#         df = pd.DataFrame(export_data)
#         file_name = f"Dividend_Payouts-{dividend.financial_year}-{
#         datetime.now().strftime('%Y-%m-%d_%I-%M-%S-%p')}.csv"
#
#         csv_buffer = StringIO()
#         df.to_csv(csv_buffer, index=False)
#         file_data = BytesIO(csv_buffer.getvalue().encode('utf-8'))
#
#         s3_url = upload_to_s3(file_data, file_name)
#
#         if not s3_url:
#             logger.error(
#                 f"Failed to upload export file for dividend {dividend_id}")
#             return
#
#         template_name = 'export_complete.html'
#         context = {
#             'user_fullname': f"{user.first_name} {user.last_name}",
#             'file_url': s3_url,
#             'export_type': 'Dividend Payout'
#         }
#         template = get_template(template_name)
#         email_template = template.render(context)
#
#         sender = f'{organization_user.organization.name} <{email.name or "no-reply@sharedirect.com"}>'
#         subject = 'Your Dividend Payout Export is Ready'
#         body_text = f'Your dividend payout export is ready. Download it here: {s3_url}'
#
#         email_client = SESEmailClient()
#         email_client.send_email(
#             sender=sender,
#             recipients=[user.email],
#             subject=subject,
#             body_html=email_template,
#             body_text=body_text
#         )
#
#         logger.info(f"Successfully exported dividend {dividend_id} payouts for user {user.email}")
#
#     except Exception as e:
#         logger.error(f"Error exporting dividend payouts: {str(e)}")
#         logger.error(traceback.format_exc())
#
#
# @shared_task
# def process_bulk_shareholder_upload(validated_data, user_id):
#     try:
#         logger.info("Processing bulk shareholder upload")
#
#         user = User.objects.get(id=user_id)
#         organization = OrganizationUser.objects.get(user=user).organization
#         email = CustomType.objects.filter(is_active=True, is_default=True, category_name='default_email').first()
#         organization_user = OrganizationUser.objects.get(user=user)
#
#         branch = Branch.objects.get(
#             id=validated_data['branch'], is_active=True)
#
#         shareholders_data = validated_data['shareholders']
#
#         failed_shareholders = []
#         saved_shareholders = []
#
#         for item in shareholders_data:
#             serializer = SingleShareholderSerializer(
#                 data=item,
#                 context={'branch': branch,
#                          'organization': organization,
#                          'entity_type': validated_data['entity_type'],
#                          'user': user
#                          }
#             )
#             if serializer.is_valid():
#                 try:
#                     shareholder = serializer.save()
#                     saved_shareholders.append(shareholder)
#                 except django_db_utils.IntegrityError as e:
#                     if "phone_number" in str(e):
#                         item['error'] = "A shareholder with this phone number already exists"
#                     else:
#                         item['error'] = "This record conflicts with an existing shareholder"
#                     failed_shareholders.append(item)
#                 except Exception as e:
#                     item['error'] = str(e)
#                     failed_shareholders.append(item)
#             else:
#                 item['error'] = serializer.errors
#                 failed_shareholders.append(item)
#
#         s3_result = None
#         if failed_shareholders:
#             df = pd.DataFrame(failed_shareholders)
#             csv_buffer = StringIO()
#             df.to_csv(csv_buffer, index=False)
#             file_data = BytesIO(csv_buffer.getvalue().encode('utf-8'))
#
#             logger.info("Uploading failed shareholders to S3")
#             s3_result = upload_to_s3(
#                 file_data,
#                 f'Failed_ShareholdersUpload-{datetime.now().strftime("%Y-%m-%d-%H%M_%S")}.csv'
#             )
#
#         saved_count = len(saved_shareholders)
#         failed_count = len(failed_shareholders)
#
#         context = {
#             "user_fullname": f"{user.first_name} {user.last_name}",
#             'saved_count': saved_count,
#             'failed_count': failed_count,
#             'failed_url': s3_result if s3_result else None
#         }
#
#         template = get_template('bulk_shareholder_response.html')
#         html_content = template.render(context)
#
#         sender = f'{organization_user.organization.name} <{email.name or "no-reply@sharedirect.com"}>'
#         subject = 'Bulk Shareholder Upload Completed'
#
#         email_client = SESEmailClient()
#         email_client.send_email(
#             sender=sender,
#             recipients=[user.email],
#             subject=subject,
#             body_html=html_content,
#             body_text=""
#         )
#
#         logger.info("Successfully processed bulk shareholder upload")
#
#     except Exception as e:
#         logger.error(f"Error processing bulk shareholder upload: {str(e)}")
#         logger.error(traceback.format_exc())
