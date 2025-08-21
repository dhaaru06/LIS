from django import template
from django.utils.safestring import mark_safe

register = template.Library()

@register.simple_tag
def compare_result(result,lv,hv):
    if float(result) < float(lv):
       return mark_safe('<i class="fas fa-arrow-down" style="color:red"></i>')
    elif float(result) > float(hv):
        return mark_safe('<i class="fas fa-arrow-up" style="color:green"></i>')
    return ""
