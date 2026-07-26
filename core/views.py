from rest_framework import generics
from .models import Contract
from .serializers import ContractSerializer


class ContractCreateAPIView(generics.CreateAPIView):
    """接收客户咨询表单提交"""
    queryset = Contract.objects.all()
    serializer_class = ContractSerializer
