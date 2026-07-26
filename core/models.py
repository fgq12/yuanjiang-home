from django.db import models


class Contract(models.Model):
    """客户咨询表单"""

    contact_name = models.CharField('联系人', max_length=100)
    phone = models.CharField('联系电话', max_length=20)
    company = models.CharField('公司/品牌', max_length=200, blank=True)
    project_type = models.CharField('项目类型', max_length=50)
    quantity = models.CharField('预计数量', max_length=100, blank=True)
    city = models.CharField('交付城市', max_length=100)
    budget = models.CharField('预算区间', max_length=50, blank=True)
    description = models.TextField('需求说明')
    created_at = models.DateTimeField('提交时间', auto_now_add=True)

    class Meta:
        db_table = 'contract'
        verbose_name = '客户咨询'
        verbose_name_plural = '客户咨询'
        ordering = ['-created_at']

    def __str__(self):
        return f'{self.contact_name} - {self.company or "个人"}'
