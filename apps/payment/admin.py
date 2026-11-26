from django.contrib import admin
from .models import (
    PaymentBouncedEmails,
    PaymentDeposits,
    PaymentFormThemes,
    PaymentGateways,
    PaymentGatewaysMerchants,
    PaymentLineItems,
    PaymentMerchantConfigs,
    PaymentMerchants,
    PaymentPaymentTypes,
    PaymentPayoutCharges,
    PaymentPayouts,
    PaymentRequestLogs,
    PaymentServiceChargeConfigs,
    PaymentSubscriptions,
    PaymentTransactionalEmails,
    SchemaMigrations,
)


@admin.register(PaymentBouncedEmails)
class PaymentBouncedEmailsAdmin(admin.ModelAdmin):
    list_display = ('id', 'email', 'bounce_type', 'created_at', 'updated_at')
    search_fields = ('email',)
    list_filter = ('bounce_type',)


@admin.register(PaymentDeposits)
class PaymentDepositsAdmin(admin.ModelAdmin):
    list_display = ('id', 'payment_merchant', 'amount', 'currency', 'status', 'created_at')
    search_fields = ('payment_merchant__account_name', 'currency')
    list_filter = ('status', 'currency')


@admin.register(PaymentFormThemes)
class PaymentFormThemesAdmin(admin.ModelAdmin):
    list_display = ('id', 'payment_merchant', 'created_at', 'updated_at')
    search_fields = ('payment_merchant__account_name',)


@admin.register(PaymentGateways)
class PaymentGatewaysAdmin(admin.ModelAdmin):
    list_display = ('id', 'name', 'gateway_type', 'default_charge', 'created_at')
    search_fields = ('name', 'gateway_type')
    list_filter = ('gateway_type',)


@admin.register(PaymentGatewaysMerchants)
class PaymentGatewaysMerchantsAdmin(admin.ModelAdmin):
    list_display = ('id', 'merchant_id', 'gateway_id', 'created_at')
    search_fields = ('merchant_id', 'gateway_id')


@admin.register(PaymentLineItems)
class PaymentLineItemsAdmin(admin.ModelAdmin):
    list_display = ('id', 'description', 'currency', 'unit_amount', 'quantity', 'created_at')
    search_fields = ('description', 'currency')
    list_filter = ('currency',)


@admin.register(PaymentMerchantConfigs)
class PaymentMerchantConfigsAdmin(admin.ModelAdmin):
    list_display = ('id', 'payment_merchant', 'show_cards', 'show_mobile_money', 'created_at')
    search_fields = ('payment_merchant__account_name',)
    list_filter = ('show_cards', 'show_mobile_money')


@admin.register(PaymentMerchants)
class PaymentMerchantsAdmin(admin.ModelAdmin):
    list_display = ('id', 'account_name', 'is_active', 'currency', 'created_at')
    search_fields = ('account_name', 'currency')
    list_filter = ('is_active', 'currency')


@admin.register(PaymentPaymentTypes)
class PaymentPaymentTypesAdmin(admin.ModelAdmin):
    list_display = ('id', 'code', 'name', 'created_at')
    search_fields = ('code', 'name')
    list_filter = ('code',)


@admin.register(PaymentPayoutCharges)
class PaymentPayoutChargesAdmin(admin.ModelAdmin):
    list_display = ('id', 'payment_merchant', 'mtn_gh', 'vodafone_gh', 'created_at')
    search_fields = ('payment_merchant__account_name',)
    list_filter = ('mtn_gh', 'vodafone_gh')


@admin.register(PaymentPayouts)
class PaymentPayoutsAdmin(admin.ModelAdmin):
    list_display = ('id', 'payment_merchant', 'amount', 'currency', 'status', 'created_at')
    search_fields = ('payment_merchant__account_name', 'currency')
    list_filter = ('status', 'currency')


@admin.register(PaymentRequestLogs)
class PaymentRequestLogsAdmin(admin.ModelAdmin):
    list_display = ('id', 'transaction_uuid', 'amount', 'status', 'created_at')
    search_fields = ('transaction_uuid', 'status')
    list_filter = ('status',)


@admin.register(PaymentServiceChargeConfigs)
class PaymentServiceChargeConfigsAdmin(admin.ModelAdmin):
    list_display = ('id', 'payment_merchant', 'payment_payment_type', 'charge', 'created_at')
    search_fields = ('payment_merchant__account_name', 'payment_payment_type__name')
    list_filter = ('charge',)


@admin.register(PaymentSubscriptions)
class PaymentSubscriptionsAdmin(admin.ModelAdmin):
    list_display = ('id', 'customer_first_name', 'amount', 'currency', 'status', 'created_at')
    search_fields = ('customer_first_name', 'currency')
    list_filter = ('status', 'currency')


@admin.register(PaymentTransactionalEmails)
class PaymentTransactionalEmailsAdmin(admin.ModelAdmin):
    list_display = ('id', 'email', 'subject', 'created_at')
    search_fields = ('email', 'subject')
    list_filter = ('subject',)


@admin.register(SchemaMigrations)
class SchemaMigrationsAdmin(admin.ModelAdmin):
    list_display = ('version',)
    search_fields = ('version',)