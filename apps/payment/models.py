from django.db import models
from django.contrib.auth import get_user_model


User = get_user_model()


# Create your models here.
class PaymentBouncedEmails(models.Model):
    id = models.BigAutoField(primary_key=True)
    email = models.CharField(blank=True, null=True)
    bounce_type = models.CharField(blank=True, null=True)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()

    class Meta:
        db_table = 'payment_bounced_emails'


class PaymentDeposits(models.Model):
    id = models.BigAutoField(primary_key=True)
    payment_merchant = models.ForeignKey('PaymentMerchants', models.DO_NOTHING, blank=True, null=True)
    amount = models.DecimalField(max_digits=65535, decimal_places=65535, blank=True, null=True)
    previous_balance = models.DecimalField(max_digits=65535, decimal_places=65535, blank=True, null=True)
    balance = models.DecimalField(max_digits=65535, decimal_places=65535, blank=True, null=True)
    transaction_date = models.DateTimeField(blank=True, null=True)
    currency = models.CharField(blank=True, null=True)
    status = models.CharField(blank=True, null=True)
    remarks = models.TextField(blank=True, null=True)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()
    initial_amount = models.DecimalField(max_digits=65535, decimal_places=65535, blank=True, null=True)

    class Meta:
        db_table = 'payment_deposits'


class PaymentFormThemes(models.Model):
    id = models.BigAutoField(primary_key=True)
    button_text_color = models.CharField(blank=True, null=True)
    button_background_color = models.CharField(blank=True, null=True)
    button_border_color = models.CharField(blank=True, null=True)
    button_border_width = models.CharField(blank=True, null=True)
    button_hover_border_width = models.CharField(blank=True, null=True)
    button_height = models.CharField(blank=True, null=True)
    button_width = models.CharField(blank=True, null=True)
    button_hover_text_color = models.CharField(blank=True, null=True)
    button_hover_background_color = models.CharField(blank=True, null=True)
    button_hover_border_color = models.CharField(blank=True, null=True)
    input_background_color = models.CharField(blank=True, null=True)
    input_text_color = models.CharField(blank=True, null=True)
    input_border_color = models.CharField(blank=True, null=True)
    input_outline_color = models.CharField(blank=True, null=True)
    input_outline_width = models.CharField(blank=True, null=True)
    input_hover_text_color = models.CharField(blank=True, null=True)
    input_hover_border_width = models.CharField(blank=True, null=True)
    input_hover_border_color = models.CharField(blank=True, null=True)
    payment_merchant = models.ForeignKey('PaymentMerchants', models.DO_NOTHING)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()

    class Meta:
        db_table = 'payment_form_themes'


class PaymentGateways(models.Model):
    id = models.BigAutoField(primary_key=True)
    name = models.CharField(blank=True, null=True)
    secret_key = models.CharField(blank=True, null=True)
    account_key = models.CharField(blank=True, null=True)
    client_key = models.CharField(blank=True, null=True)
    gateway_type = models.CharField(blank=True, null=True)
    default_charge = models.DecimalField(max_digits=65535, decimal_places=65535, blank=True, null=True)
    profit_charge = models.DecimalField(max_digits=65535, decimal_places=65535, blank=True, null=True)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()
    default_for_all = models.BooleanField(blank=True, null=True)
    code = models.CharField(blank=True, null=True)
    default_for_withdrawal = models.BooleanField(blank=True, null=True)

    class Meta:
        db_table = 'payment_gateways'
        unique_together = (('code', 'gateway_type'),)


class PaymentGatewaysMerchants(models.Model):
    merchant_id = models.BigIntegerField()
    gateway_id = models.BigIntegerField()
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()

    class Meta:
        db_table = 'payment_gateways_merchants'


class PaymentLineItems(models.Model):
    id = models.BigAutoField(primary_key=True)
    description = models.CharField(blank=True, null=True)
    currency = models.CharField(blank=True, null=True)
    unit_amount = models.FloatField(blank=True, null=True)
    quantity = models.IntegerField(blank=True, null=True)
    metadata = models.JSONField()
    request_log_id = models.BigIntegerField(blank=True, null=True)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()

    class Meta:
        db_table = 'payment_line_items'


class PaymentMerchantConfigs(models.Model):
    id = models.BigAutoField(primary_key=True)
    show_cards = models.BooleanField(blank=True, null=True)
    show_mobile_money = models.BooleanField(blank=True, null=True)
    default_logo = models.CharField(blank=True, null=True)
    payment_merchant = models.ForeignKey('PaymentMerchants', models.DO_NOTHING, blank=True, null=True)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()
    send_customer_email = models.BooleanField(blank=True, null=True)
    receive_transaction_emails = models.BooleanField(blank=True, null=True)

    class Meta:
        db_table = 'payment_merchant_configs'


class PaymentMerchants(models.Model):
    id = models.BigAutoField(primary_key=True)
    account_name = models.CharField(blank=True, null=True)
    access_key = models.CharField(blank=True, null=True)
    is_active = models.BooleanField(blank=True, null=True)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()
    profile_id = models.CharField(blank=True, null=True)
    user_user = models.ForeignKey(User, models.DO_NOTHING, blank=True, null=True)
    secret_key = models.CharField(blank=True, null=True)
    token = models.CharField(blank=True, null=True)
    total_balance = models.DecimalField(max_digits=65535, decimal_places=65535, blank=True, null=True)
    total_withdrawals = models.DecimalField(max_digits=65535, decimal_places=65535, blank=True, null=True)
    currency = models.CharField(blank=True, null=True)
    total_income = models.DecimalField(max_digits=65535, decimal_places=65535, blank=True, null=True)
    deleted_at = models.DateTimeField(blank=True, null=True)
    hubtel_account = models.CharField(blank=True, null=True)
    hubtel_client = models.CharField(blank=True, null=True)
    hubtel_secret = models.CharField(blank=True, null=True)
    bank_name = models.CharField(blank=True, null=True)
    bank_branch = models.CharField(blank=True, null=True)
    account_number = models.CharField(blank=True, null=True)
    billing_address = models.TextField(blank=True, null=True)
    mailing_address = models.TextField(blank=True, null=True)
    physical_address = models.TextField(blank=True, null=True)
    contact_person = models.CharField(blank=True, null=True)
    contact_phone_number = models.CharField(blank=True, null=True)
    display_name = models.CharField(blank=True, null=True)
    public_id = models.UUIDField(blank=True, null=True)
    notification_email = models.CharField(blank=True, null=True)
    risk_level = models.CharField(blank=True, null=True)

    class Meta:
        db_table = 'payment_merchants'


class PaymentPaymentTypes(models.Model):
    id = models.BigAutoField(primary_key=True)
    code = models.CharField()
    name = models.CharField()
    currencies = models.TextField()  # This field type is a guess.
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()

    class Meta:
        db_table = 'payment_payment_types'


class PaymentPayoutCharges(models.Model):
    id = models.BigAutoField(primary_key=True)
    mtn_gh = models.DecimalField(max_digits=65535, decimal_places=65535, blank=True, null=True)
    vodafone_gh = models.DecimalField(max_digits=65535, decimal_places=65535, blank=True, null=True)
    airtel_gh = models.DecimalField(max_digits=65535, decimal_places=65535, blank=True, null=True)
    payment_merchant = models.ForeignKey(PaymentMerchants, models.DO_NOTHING)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()

    class Meta:
        db_table = 'payment_payout_charges'


class PaymentPayouts(models.Model):
    id = models.BigAutoField(primary_key=True)
    payment_merchant = models.ForeignKey(PaymentMerchants, models.DO_NOTHING, blank=True, null=True)
    previous_balance = models.DecimalField(max_digits=65535, decimal_places=65535, blank=True, null=True)
    balance = models.DecimalField(max_digits=65535, decimal_places=65535, blank=True, null=True)
    amount = models.DecimalField(max_digits=65535, decimal_places=65535, blank=True, null=True)
    currency = models.CharField(blank=True, null=True)
    remarks = models.TextField(blank=True, null=True)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()
    transaction_id = models.CharField(blank=True, null=True)
    transaction_start_date = models.DateTimeField(blank=True, null=True)
    transaction_end_date = models.DateTimeField(blank=True, null=True)
    object = models.CharField(blank=True, null=True)
    destination = models.CharField(blank=True, null=True)
    failure_message = models.CharField(blank=True, null=True)
    failure_code = models.CharField(blank=True, null=True)
    metadata = models.JSONField(blank=True, null=True)
    statement_descriptor = models.CharField(blank=True, null=True)
    status = models.CharField(blank=True, null=True)
    destination_type = models.CharField(blank=True, null=True)
    transaction_date = models.DateTimeField(blank=True, null=True)
    public_id = models.UUIDField(blank=True, null=True)
    charge = models.DecimalField(max_digits=65535, decimal_places=65535, blank=True, null=True)
    reference_number = models.CharField(blank=True, null=True)
    gateway_code = models.CharField(blank=True, null=True)
    callback_url = models.CharField(blank=True, null=True)
    refunded = models.BooleanField(blank=True, null=True)
    send_merchant_email = models.BooleanField(blank=True, null=True)

    class Meta:
        db_table = 'payment_payouts'


class PaymentRequestLogs(models.Model):
    id = models.BigAutoField(primary_key=True)
    transaction_uuid = models.CharField(blank=True, null=True)
    reference_number = models.CharField(blank=True, null=True)
    amount = models.DecimalField(max_digits=65535, decimal_places=65535, blank=True, null=True)
    status = models.CharField(blank=True, null=True)
    internal_ref = models.CharField(blank=True, null=True)
    response = models.TextField(blank=True, null=True)
    deleted_at = models.DateTimeField(blank=True, null=True)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()
    payment_merchant = models.ForeignKey(PaymentMerchants, models.DO_NOTHING, blank=True, null=True)
    payment_token = models.CharField(blank=True, null=True)
    currency = models.CharField(blank=True, null=True)
    tokenize = models.BooleanField(blank=True, null=True)
    metadata = models.JSONField(blank=True, null=True)
    redirect_url = models.CharField(blank=True, null=True)
    subscription_frequency = models.CharField(blank=True, null=True)
    subscription_start_date = models.DateField(blank=True, null=True)
    product_image_url = models.CharField(blank=True, null=True)
    payment_subscription = models.ForeignKey('PaymentSubscriptions', models.DO_NOTHING, blank=True, null=True)
    billing_address = models.JSONField(blank=True, null=True)
    customer_first_name = models.CharField(blank=True, null=True)
    customer_last_name = models.CharField(blank=True, null=True)
    customer_other_names = models.CharField(blank=True, null=True)
    email = models.CharField(blank=True, null=True)
    phone_number = models.CharField(blank=True, null=True)
    customer_full_name = models.CharField(blank=True, null=True)
    payment_method_code = models.CharField(blank=True, null=True)
    callback_url = models.CharField(blank=True, null=True)
    amount_after_charges = models.DecimalField(max_digits=65535, decimal_places=65535, blank=True, null=True)
    settlement_date = models.DateTimeField(blank=True, null=True)
    transaction_date = models.DateTimeField(blank=True, null=True)
    payment_payout = models.ForeignKey(PaymentPayouts, models.DO_NOTHING, blank=True, null=True)
    product_list = models.JSONField(blank=True, null=True)
    charge_customer = models.BooleanField(blank=True, null=True)
    temp_client_ref = models.CharField(blank=True, null=True)
    charges = models.DecimalField(max_digits=65535, decimal_places=65535, blank=True, null=True)
    gateway_code = models.CharField(blank=True, null=True)
    customer_comments = models.CharField(blank=True, null=True)
    client_ip = models.CharField(blank=True, null=True)
    device_fingerprint = models.CharField(blank=True, null=True)
    profit = models.DecimalField(max_digits=65535, decimal_places=65535, blank=True, null=True)
    payment_source_type = models.CharField(blank=True, null=True)
    payment_source_number = models.CharField(blank=True, null=True)
    payment_source_expiry = models.CharField(blank=True, null=True)
    payment_source_token = models.CharField(blank=True, null=True)
    payment_source_object_type = models.CharField(blank=True, null=True)
    original_currency = models.CharField(blank=True, null=True)
    original_amount = models.DecimalField(max_digits=65535, decimal_places=65535, blank=True, null=True)
    browser_name = models.CharField(blank=True, null=True)
    string = models.CharField(blank=True, null=True)
    browser_version = models.CharField(blank=True, null=True)
    operating_system = models.CharField(blank=True, null=True)
    operating_system_version = models.CharField(blank=True, null=True)
    user_agent_raw = models.CharField(blank=True, null=True)
    device_name = models.CharField(blank=True, null=True)
    device_version = models.CharField(blank=True, null=True)
    fee_amount = models.IntegerField(blank=True, null=True)
    fee_percent = models.DecimalField(max_digits=65535, decimal_places=65535, blank=True, null=True)
    fee_destination = models.CharField(blank=True, null=True)
    use_3d_secure = models.BooleanField(blank=True, null=True)
    processor_transaction_id = models.CharField(blank=True, null=True)

    class Meta:
        db_table = 'payment_request_logs'


class PaymentServiceChargeConfigs(models.Model):
    id = models.BigAutoField(primary_key=True)
    payment_merchant = models.ForeignKey(PaymentMerchants, models.DO_NOTHING)
    payment_payment_type = models.ForeignKey(PaymentPaymentTypes, models.DO_NOTHING)
    charge = models.DecimalField(max_digits=65535, decimal_places=65535, blank=True, null=True)
    capped_condition = models.CharField()
    capped_amount = models.DecimalField(max_digits=65535, decimal_places=65535, blank=True, null=True)
    capped_charge = models.DecimalField(max_digits=65535, decimal_places=65535, blank=True, null=True)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()

    class Meta:
        db_table = 'payment_service_charge_configs'
        unique_together = (('payment_merchant', 'payment_payment_type'),)


class PaymentSubscriptions(models.Model):
    id = models.BigAutoField(primary_key=True)
    customer_first_name = models.CharField(blank=True, null=True)
    subscription_token = models.CharField(blank=True, null=True)
    payment_merchant = models.ForeignKey(PaymentMerchants, models.DO_NOTHING, blank=True, null=True)
    amount = models.DecimalField(max_digits=65535, decimal_places=65535, blank=True, null=True)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()
    frequency = models.CharField(blank=True, null=True)
    start_date = models.DateField(blank=True, null=True)
    currency = models.CharField(blank=True, null=True)
    customer_last_name = models.CharField(blank=True, null=True)
    customer_other_names = models.CharField(blank=True, null=True)
    card_number = models.CharField(blank=True, null=True)
    card_expiry = models.CharField(blank=True, null=True)
    email = models.CharField(blank=True, null=True)
    product_list = models.JSONField(blank=True, null=True)
    callback_url = models.CharField(blank=True, null=True)
    phone_number = models.CharField(blank=True, null=True)
    metadata = models.JSONField(blank=True, null=True)
    status = models.BooleanField(blank=True, null=True)
    public_id = models.UUIDField(blank=True, null=True)
    redirect_url = models.CharField(blank=True, null=True)
    product_image_url = models.CharField(blank=True, null=True)
    object = models.CharField(blank=True, null=True)
    deleted_at = models.DateTimeField(blank=True, null=True)
    page_name = models.CharField(blank=True, null=True)
    slug = models.CharField(blank=True, null=True)
    allow_customer_comments = models.BooleanField(blank=True, null=True)

    class Meta:
        db_table = 'payment_subscriptions'


class PaymentTransactionalEmails(models.Model):
    id = models.BigAutoField(primary_key=True)
    email = models.CharField(blank=True, null=True)
    to = models.CharField(blank=True, null=True)
    subject = models.CharField(blank=True, null=True)
    template = models.CharField(blank=True, null=True)
    user_user = models.ForeignKey(User, models.DO_NOTHING, blank=True, null=True)
    template_data = models.TextField(blank=True, null=True)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()
    emailable_id = models.CharField(blank=True, null=True)
    emailable_type = models.CharField(blank=True, null=True)

    class Meta:
        db_table = 'payment_transactional_emails'


class SchemaMigrations(models.Model):
    version = models.CharField(primary_key=True)

    class Meta:
        db_table = 'schema_migrations'