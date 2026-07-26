from django.contrib import admin
from django.urls import path
from core.views import ContractCreateAPIView

urlpatterns = [
    path('admin/', admin.site.urls),
    path('api/contract/', ContractCreateAPIView.as_view(), name='api-contract'),
]
