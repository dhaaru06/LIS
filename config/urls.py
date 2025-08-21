from django.contrib import admin
from django.urls import path,include
from django.contrib.sitemaps.views import sitemap
from django.views.generic.base import TemplateView
from lis.sitemaps import *

sitemaps = {
    'static':StaticSitemap,
    'abbreviation':AbbreviationSitemap,
    'blood':BloodSitemap,
    'unit':UnitSitemap,
    'category':CategorySitemap,
    'specimen':SpecimenSitemap,
    'test':TestSitemap,
    'doctor':DoctorSitemap,
}

urlpatterns = [
    path('sitemap.xml',sitemap,{'sitemaps':sitemaps},name="django.contrib.sitemaps.views.sitemap"),
    path('robots.txt',TemplateView.as_view(template_name="robots.txt",content_type="text/plain")),
    path('admin/', admin.site.urls),
    path('',include('lis.urls')),
]
