from rest_framework import serializers
from .models import Contract


class ContractSerializer(serializers.ModelSerializer):
    class Meta:
        model = Contract
        fields = [
            'id',
            'contact_name',
            'phone',
            'company',
            'project_type',
            'quantity',
            'city',
            'budget',
            'description',
            'created_at',
        ]
        read_only_fields = ['id', 'created_at']
