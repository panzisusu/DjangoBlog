import markdown as md
from django import template
from django.utils.safestring import mark_safe

register = template.Library()

@register.filter(name='markdown')
def markdown_filter(value):
    """
    將 Markdown 文字轉換為 HTML，在 template 中使用方式：
    {{ post.content | markdown }}
    """
    extensions = ['extra', 'codehilite', 'toc']
    result = md.markdown(value or '', extensions=extensions)
    return mark_safe(result)
