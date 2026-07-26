from django.contrib import admin
from .models import Contract


@admin.register(Contract)
class ContractAdmin(admin.ModelAdmin):
    list_display = ['contact_name', 'phone', 'company', 'project_type', 'quantity', 'city', 'budget']
    search_fields = ['contact_name', 'phone', 'company']
    list_filter = ['project_type', 'budget']
