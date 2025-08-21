from django.urls import path
from . import views

urlpatterns = [
    
    path('login',views.login,name='login'),
    path('logout',views.logout,name='logout'),
    path('version',views.version,name='version'),
    
    path('',views.dashboard,name="dashboard"),
    path('dashboard',views.dashboard,name="dashboard"),

    path('abbreviation',views.abbreviation,name="abbreviation"),
    path('abbreviation/create/', views.abbreviation_create, name='abbreviation_create'),
    path('abbreviation/edit/<int:id>', views.abbreviation_update, name='abbreviation_update'),

    path('blood',views.blood,name="blood"),
    path('blood/create/', views.blood_create, name='blood_create'),
    path('blood/edit/<int:id>', views.blood_update, name='blood_update'),

    path('unit',views.unit,name="unit"),
    path('unit/create/', views.unit_create, name='unit_create'),
    path('unit/edit/<int:id>', views.unit_update, name='unit_update'),

    path('category',views.category,name="category"),
    path('category/create/', views.category_create, name='category_create'),
    path('category/edit/<int:id>', views.category_update, name='category_update'),

    path('specimen',views.specimen,name="specimen"),
    path('specimen/create/', views.specimen_create, name='specimen_create'),
    path('specimen/edit/<int:id>', views.specimen_update, name='specimen_update'),

    path('test',views.test,name="test"),
    path('test/create/', views.test_create, name='test_create'),
    path('test/edit/<int:id>', views.test_update, name='test_update'),

    path('test_particular/<int:id>',views.test_particular,name="test_particular"),
    path('particular/edit/<int:id>',views.test_particular_update,name="test_particular_update"),

    path('invoice',views.invoice,name="invoice"),
    path('invoice/edit/<int:id>',views.invoice_update,name="invoice_update"),
    path('invoice_list',views.invoice_list,name="invoice_list"),

    path('doctor',views.doctor,name='doctor'),
    path('doctor/create/',views.doctor_create,name='doctor_create'),
    path('doctor/edit/<int:id>',views.doctor_update,name='doctor_update'),
    path('commission/pay/<int:d_id>',views.pay_commission,name='pay_commission'),

    path('patient',views.patient,name='patient'),

    path('settings',views.settings,name='settings'),

    path('report/<str:component>/<str:id>',views.report,name="report"),

    path('client',views.read_from_client,name='client'),
    path('fetch/<str:id>',views.fetch_stream,name='fetch'),
    
    path('bulkmsg',views.bulkmessage,name='bulkmsg'),
]