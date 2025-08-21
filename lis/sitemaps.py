from django.contrib.sitemaps import Sitemap
from django.urls import reverse
from .models import *

class StaticSitemap(Sitemap):
    def items(self):
        return [
            'version', 'dashboard',
            'abbreviation', 'abbreviation_create',
            'blood', 'blood_create',
            'unit', 'unit_create',
            'category', 'category_create', 
            'specimen', 'specimen_create', 
            'test', 'test_create', 
            'invoice', 'invoice_list',
            'doctor', 'doctor_create',
            'patient', 'settings', 
        ]
    
    def location(self, item):
        return reverse(item)
    

class AbbreviationSitemap(Sitemap):
    def items(self):
        return Abbreviation.objects.all()
    
class BloodSitemap(Sitemap):
    def items(self):
        return BloodGroup.objects.all()
    
class UnitSitemap(Sitemap):
    def items(self):
        return Unit.objects.all()
    
class CategorySitemap(Sitemap):
    def items(self):
        return Category.objects.all()
    
class SpecimenSitemap(Sitemap):
    def items(self):
        return Specimen.objects.all()
    
class TestSitemap(Sitemap):
    def items(self):
        return Test.objects.all()
    
class DoctorSitemap(Sitemap):
    def items(self):
        return Doctor.objects.all()