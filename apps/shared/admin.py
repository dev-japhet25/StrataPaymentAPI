from django.contrib import admin

from apps.shared.models import CustomType


@admin.register(CustomType)
class CustomTypeAdmin(admin.ModelAdmin):
    list_display = ('name', 'category_name','date_created', 'date_modified', 'is_active', 'is_default', 'is_hidden')
    search_fields = ('name', 'category_name')
