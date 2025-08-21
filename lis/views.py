import csv
import pandas as pd
from django.shortcuts import render,redirect
from django.contrib import messages
from . models import *
from functools import reduce
from itertools import groupby
import json
from django.http import JsonResponse
from django.views.decorators.csrf import csrf_exempt
from datetime import datetime
from django.db.models import Count
from django.db.models import Subquery, Sum, OuterRef, ExpressionWrapper, F, FloatField
from django.contrib.auth import login as auth_login,logout as auth_logout,authenticate
from django.contrib.auth.decorators import login_not_required
from django.core.exceptions import PermissionDenied

def get_seo_context(title, description, keywords,request, image="/static/assets/images/fav.jpeg"):
    return {
        "title": title,
        "description": description,
        "keywords":keywords,
        "og_title": title,
        "og_description": description,
        "og_url": request.build_absolute_uri(),
        "og_image": image,
    }

@login_not_required
def login(request):
    if request.method == "POST":
        username = request.POST.get('username','') or ''
        password = request.POST.get('password','') or ''
        user = authenticate(username = username,password = password)
        if user is not None:
            auth_login(request,user)
            messages.success(request,'Login Success')
            return redirect("/dashboard")
        else:
            messages.error(request,"Invalid Credentials")
    return render(request,template_name="lis/login.html")

@login_not_required
def logout(request):
    if request.user:
        auth_logout(request)
    return redirect('login')

def version(request):
    builds = UnilisExe.objects.filter(status = 'active')
    context = {
        'builds':builds
    }
    return render(request,template_name="lis/version.html",context=context)

def dashboard(request):

    seo = get_seo_context(
        "Unilis Dashboard - Laboratory Information System",
        "Welcome to Unilis, your all-in-one Laboratory Information System for managing patient records, appointments, blood and pathological data, stock management, and HL7 data integration. Streamline your laboratory operations with Unilis.",
        "Unilis, Laboratory Information System, HL7 integration, lab management software, patient records, medical data, blood analysis, test reports, pathology software, cloud-based lab system",
        request,
    )

    patients = Patient.objects.aggregate(total=Count('id'))
    tests = Test.objects.aggregate(total = Count('id'))
    invoices = Invoice.objects.aggregate(total = Count('id'))
    abbr = Abbreviation.objects.aggregate(total = Count('id'))
    blood = BloodGroup.objects.aggregate(total = Count('id'))
    unit = Unit.objects.aggregate(total = Count('id'))
    doctor = Doctor.objects.aggregate(total = Count('id'))
    
    commission_subquery = Commission.objects.filter(
        doctor_id = OuterRef('id')
    ).values('doctor_id').annotate(
        paid_commission=Sum('amount')
    ).values('paid_commission')

    doctors_with_stats = Doctor.objects.annotate(
        total_invoices=Count('doctor'),
        total_commission=Sum(
            ExpressionWrapper(
                F('doctor__subtotal') * F('commission') / 100,  # Commission = subtotal * commission%
                output_field=FloatField()
            )
        ),
        paid_commission = Subquery(commission_subquery,output_field=FloatField()),
    ).annotate(
        balance_commission = ExpressionWrapper(
            F('total_commission') - F('paid_commission'),
            output_field=FloatField()
        )
    )

    commission = doctors_with_stats.aggregate(total = Sum('balance_commission'))
    
    context = {
        'patients':patients,
        'tests':tests,
        'invoices':invoices,
        'abbr':abbr,
        'blood':blood,
        'unit':unit,
        'doctor':doctor,
        'commission':commission,
        'seo':seo
    }
    return render(request,template_name="lis/dashboard.html",context=context)

####

def abbreviation(request):
    abbrs = Abbreviation.objects.all()
    seo = get_seo_context(
        "Unilis | Abbreviation",
        "Discover the meaning of abbreviations, their types, and how they are used in everyday language. Learn common examples and explore the difference between abbreviations, acronyms, and initialisms.",
        "Unilis, Laboratory Information System, HL7 integration, lab management software, patient records, medical data, blood analysis, test reports, pathology software, cloud-based lab system",
        request,
    )
    context = {
        'abbrs':abbrs,
        'seo':seo,
    }
    return render(request,template_name='lis/abbreviation.html',context=context)

def abbreviation_create(request):
    seo = get_seo_context(
        "Unilis | Abbreviation Create",
        "Discover the meaning of abbreviations, their types, and how they are used in everyday language. Learn common examples and explore the difference between abbreviations, acronyms, and initialisms.",
        "Unilis, Laboratory Information System, HL7 integration, lab management software, patient records, medical data, blood analysis, test reports, pathology software, cloud-based lab system",
        request,
    )
    context = {
        'seo':seo
    }
    if request.method == "POST":
        try:
            longName = request.POST.get('longName')
            shortName = request.POST.get('shortName')
            abbr = Abbreviation.objects.create(word = shortName , meaning = longName)
            messages.success(request,'Abbreviation Created')
        except Exception as e:
            messages.error(request,str(e))
        return redirect('/abbreviation')
    return render(request,template_name="lis/partials/abbreviation/create.html",context=context)

def abbreviation_update(request,id):
    seo = get_seo_context(
        "Unilis | Abbreviation Edit",
        "Discover the meaning of abbreviations, their types, and how they are used in everyday language. Learn common examples and explore the difference between abbreviations, acronyms, and initialisms.",
        "Unilis, Laboratory Information System, HL7 integration, lab management software, patient records, medical data, blood analysis, test reports, pathology software, cloud-based lab system",
        request,
    )
    try:
        status_choices = Abbreviation._meta.get_field('status').choices
        abbr = Abbreviation.objects.get(pk=id)
        context = {
            'abbr':abbr,
            'status_choices':status_choices,
            'seo':seo,
        }
        if request.method == "POST" and request.POST.get('_method') == "update" and abbr is not None:
            abbr.word = request.POST.get('shortName')
            abbr.meaning = request.POST.get('longName')
            abbr.status = request.POST.get('status')
            if not request.user.has_perm('lis.change_abbreviation'):
                raise PermissionDenied("You do not have permission to change Abbreviation.")
            abbr.save()
            messages.success(request, 'Abbreviation Updated')
            return redirect('/abbreviation')
        elif request.method == "POST" and request.POST.get('_method') == "delete" and abbr is not None:
            if not request.user.has_perm('lis.delete_abbreviation'):
                raise PermissionDenied("You do not have permission to delete Abbreviation.")
            abbr.delete()
            messages.success(request,"Deleted")
    except Exception as e:
        messages.error(request,str(e))
        return redirect('/abbreviation')
    return render(request,template_name="lis/partials/abbreviation/update.html",context=context)

####

def blood(request):
    seo = get_seo_context(
        "Unilis | Blood Group",
        "Discover advanced blood group analysis with Unilis Laboratory Information System. Our HL7-compliant system ensures seamless medical data integration, accurate blood group reporting, and enhanced healthcare management. Learn more today!",
        "Blood group analysis, HL7 laboratory system, Unilis LIS, medical data integration, laboratory information system, blood test reports, patient record management, healthcare automation, HL7 compliance, medical laboratory software",
        request,
    )
    bloods = BloodGroup.objects.all()
    context = {
        'bloods':bloods,
        'seo':seo
    }
    return render(request,template_name="lis/blood.html",context=context)

def blood_create(request):
    seo = get_seo_context(
        "Unilis | Create Blood Group",
        "Discover advanced blood group analysis with Unilis Laboratory Information System. Our HL7-compliant system ensures seamless medical data integration, accurate blood group reporting, and enhanced healthcare management. Learn more today!",
        "Blood group analysis, HL7 laboratory system, Unilis LIS, medical data integration, laboratory information system, blood test reports, patient record management, healthcare automation, HL7 compliance, medical laboratory software",
        request,
    )
    context = {
        'seo':seo
    }
    try:
        if request.method == "POST":
            name = request.POST.get('name')
            desc = request.POST.get('desc')
            bg = BloodGroup.objects.create(name = name ,description = desc)
            if bg is not None:
                messages.success(request,"Blood Created")
            return redirect("/blood")
    except Exception as e:
        messages.error(request,str(e))
        return redirect("/blood")
    return render(request,template_name="lis/partials/blood/create.html",context=context)

def blood_update(request,id):
    seo = get_seo_context(
        "Unilis | Edit Blood Group",
        "Discover advanced blood group analysis with Unilis Laboratory Information System. Our HL7-compliant system ensures seamless medical data integration, accurate blood group reporting, and enhanced healthcare management. Learn more today!",
        "Blood group analysis, HL7 laboratory system, Unilis LIS, medical data integration, laboratory information system, blood test reports, patient record management, healthcare automation, HL7 compliance, medical laboratory software",
        request,
    )
    try:
        status_choices = BloodGroup._meta.get_field('status').choices
        bg = BloodGroup.objects.get(pk = id)
        if request.method == "POST" and request.POST.get('_method') == "update" and bg is not None:
            bg.name = request.POST.get('name')
            bg.description = request.POST.get('desc')
            bg.status = request.POST.get('status')
            if not request.user.has_perm('lis.change_bloodgroup'):
                raise PermissionDenied("You do not have permission to change Blood Groups.")
            bg.save()
            messages.success(request,"Blood Group Updated")
            return redirect("/blood")
        elif request.method == "POST" and request.POST.get('_method') == "delete" and bg is not None:
            if not request.user.has_perm('lis.delete_bloodgroup'):
                raise PermissionDenied("You do not have permission to delete Blood Groups.")
            bg.delete()
            messages.success(request,"Deleted")
            return redirect("/blood")
        context = {
            'bg':bg,
            'status_choices':status_choices,
            'seo':seo
        }
    except Exception as e:
        messages.error(request,str(e))
        return redirect("/blood")
    return render(request,template_name="lis/partials/blood/update.html",context=context)

####

def unit(request):
    seo = get_seo_context(
        "Unilis | Unit Management",
        "Explore comprehensive unit measurements in the HL7 Unilis Laboratory Information System. Ensure accuracy in laboratory test data, medical records, and HL7-compliant reporting for efficient diagnostics and healthcare management.",
        "Unit Measurements in Laboratory Information System, HL7 Laboratory Data, Unilis Lab System Unit Management, Laboratory Test Data Accuracy, HL7 Medical Data Integration, Unit Conversion in Laboratory Systems, Laboratory Information System (LIS) Features, Cloud-Based Laboratory Data Management",
        request,
    )
    units = Unit.objects.all()
    context = {
        'units':units,
        'seo':seo
    }
    return render(request,template_name="lis/unit.html",context=context)

def unit_create(request):
    seo = get_seo_context(
        "Unilis | Add Unit",
        "Explore comprehensive unit measurements in the HL7 Unilis Laboratory Information System. Ensure accuracy in laboratory test data, medical records, and HL7-compliant reporting for efficient diagnostics and healthcare management.",
        "Unit Measurements in Laboratory Information System, HL7 Laboratory Data, Unilis Lab System Unit Management, Laboratory Test Data Accuracy, HL7 Medical Data Integration, Unit Conversion in Laboratory Systems, Laboratory Information System (LIS) Features, Cloud-Based Laboratory Data Management",
        request,
    )
    context = {
        'seo':seo
    }
    try:
        if request.method == "POST":
            name = request.POST.get('name')
            desc = request.POST.get('desc')
            unit = Unit.objects.create(name = name ,decription = desc)
            if unit is not None:
                messages.success(request,"Unit Created")
            return redirect("/unit")
    except Exception as e:
        messages.error(request,str(e))
        return redirect("/unit")
    return render(request,template_name="lis/partials/unit/create.html",context=context)

def unit_update(request,id):
    seo = get_seo_context(
        "Unilis | Edit Unit",
        "Explore comprehensive unit measurements in the HL7 Unilis Laboratory Information System. Ensure accuracy in laboratory test data, medical records, and HL7-compliant reporting for efficient diagnostics and healthcare management.",
        "Unit Measurements in Laboratory Information System, HL7 Laboratory Data, Unilis Lab System Unit Management, Laboratory Test Data Accuracy, HL7 Medical Data Integration, Unit Conversion in Laboratory Systems, Laboratory Information System (LIS) Features, Cloud-Based Laboratory Data Management",
        request,
    )
    try:
        status_choices = Unit._meta.get_field('status').choices
        unit = Unit.objects.get(pk = id)
        context = {
            'unit':unit,
            'status_choices':status_choices,
            'seo':seo
        }
        if request.method == "POST" and request.POST.get('_method') == "update" and unit is not None:
            unit.name = request.POST.get('name')
            unit.decription = request.POST.get('desc')
            unit.status = request.POST.get('status')
            if not request.user.has_perm('lis.change_unit'):
                raise PermissionDenied("You do not have permission to change Unit.")
            unit.save()
            messages.success(request,"Unit Updated")
            return redirect("/unit")
        elif request.method == "POST" and request.POST.get('_method') == "delete" and unit is not None:
            if not request.user.has_perm('lis.delete_unit'):
                raise PermissionDenied("You do not have permission to delete Unit.")
            unit.delete()
            messages.success(request,"Deleted")
            return redirect("/unit")
    except Exception as e:
        messages.error(request,str(e))
        return redirect("/unit")
    return render(request,template_name="lis/partials/unit/update.html",context=context)

####

def category(request):
    seo = get_seo_context(
        "HL7 Unilis Laboratory Information System | Category Management",
        "Discover advanced category management features in the HL7-compliant Unilis Laboratory Information System. Streamline laboratory workflows, manage blood test categories, and enhance diagnostics with precision in medical data integration and reporting.",
        "HL7 Laboratory Information System, Unilis LIS Features, Laboratory Category Management, HL7-Compliant Laboratory Data, Medical Data Integration in LIS, Laboratory Workflow Optimization, Blood Test Categories Management, Cloud-Based LIS Solutions, Accurate Diagnostics and Reporting",
        request,
    )

    categorys = Category.objects.all()
    context = {
        'categorys':categorys,
        'seo':seo,
    }
    return render(request,template_name="lis/category.html",context=context)

def category_create(request):
    seo = get_seo_context(
        "HL7 Unilis Laboratory Information System | Category Create",
        "Discover advanced category management features in the HL7-compliant Unilis Laboratory Information System. Streamline laboratory workflows, manage blood test categories, and enhance diagnostics with precision in medical data integration and reporting.",
        "HL7 Laboratory Information System, Unilis LIS Features, Laboratory Category Management, HL7-Compliant Laboratory Data, Medical Data Integration in LIS, Laboratory Workflow Optimization, Blood Test Categories Management, Cloud-Based LIS Solutions, Accurate Diagnostics and Reporting",
        request,
    )
    context = {
        'seo':seo
    }
    try:
        if request.method == "POST":
            name = request.POST.get('name')
            short_name = request.POST.get('short_name')
            cat = Category.objects.create(name = name ,short_name = short_name)
            if cat is not None:
                messages.success(request,"Category Created")
            return redirect("/category")
    except Exception as e:
        messages.error(request,str(e))
        return redirect("/category")
    return render(request,template_name="lis/partials/category/create.html",context=context)

def category_update(request,id):
    seo = get_seo_context(
        "HL7 Unilis Laboratory Information System | Category Edit",
        "Discover advanced category management features in the HL7-compliant Unilis Laboratory Information System. Streamline laboratory workflows, manage blood test categories, and enhance diagnostics with precision in medical data integration and reporting.",
        "HL7 Laboratory Information System, Unilis LIS Features, Laboratory Category Management, HL7-Compliant Laboratory Data, Medical Data Integration in LIS, Laboratory Workflow Optimization, Blood Test Categories Management, Cloud-Based LIS Solutions, Accurate Diagnostics and Reporting",
        request,
    )
    try:
        status_choices = Category._meta.get_field('status').choices
        cat = Category.objects.get(pk = id)
        context = {
            'category':cat,
            'status_choices':status_choices,
            'seo':seo
        }
        if request.method == "POST" and request.POST.get('_method') == "update" and cat is not None:
            cat.name = request.POST.get('name')
            cat.short_name = request.POST.get('short_name')
            cat.status = request.POST.get('status')
            if not request.user.has_perm('lis.change_category'):
                raise PermissionDenied("You do not have permission to change Category.")
            cat.save()
            messages.success(request,"Category Updated")
            return redirect("/category")
        elif request.method == "POST" and request.POST.get('_method') == "delete" and cat is not None:
            if not request.user.has_perm('lis.delete_category'):
                raise PermissionDenied("You do not have permission to change Category.")
            cat.delete()
            messages.success(request,"Deleted")
            return redirect("/category")
    except Exception as e:
        messages.error(request,str(e))
        return redirect("/category")
    return render(request,template_name="lis/partials/category/update.html",context=context)

####

def specimen(request):
    specimens = Specimen.objects.all()
    
    seo = get_seo_context(
        "Unilis - Specimen HL7",
        "Discover how the Unilis Laboratory Information System manages specimen data with HL7 compliance. Track, record, and analyze specimen details for accurate diagnostics and seamless integration with healthcare systems.",
        "Specimen Management in Laboratory Information System, HL7 Specimen Data, Unilis Lab System Specimen Details, Laboratory Diagnostics and Specimen Analysis, HL7-Compliant Laboratory Systems, Specimen Tracking and Recording, LIS Features for Specimen Data, Cloud-Based Laboratory Specimen Management",
        request,
    )

    context = {
        'specimens' : specimens,
        'seo':seo
    }
    return render(request,template_name="lis/specimen.html",context=context)

def specimen_create(request):
    seo = get_seo_context(
        "Unilis - Specimen Create HL7",
        "Discover how the Unilis Laboratory Information System manages specimen data with HL7 compliance. Track, record, and analyze specimen details for accurate diagnostics and seamless integration with healthcare systems.",
        "Specimen Management in Laboratory Information System, HL7 Specimen Data, Unilis Lab System Specimen Details, Laboratory Diagnostics and Specimen Analysis, HL7-Compliant Laboratory Systems, Specimen Tracking and Recording, LIS Features for Specimen Data, Cloud-Based Laboratory Specimen Management",
        request,
    )
    context = {
        'seo':seo
    }

    try:
        if request.method == "POST":
            name = request.POST.get('name')
            speci = Specimen.objects.create(name = name)
            if speci is not None:
                messages.success(request,"Specimen Created")
            return redirect("/specimen")
    except Exception as e:
        messages.error(request,str(e))
        return redirect("/specimen")
    return render(request,template_name="lis/partials/specimen/create.html",context = context)

def specimen_update(request,id):
    seo = get_seo_context(
        "Unilis - Specimen Edit HL7",
        "Discover how the Unilis Laboratory Information System manages specimen data with HL7 compliance. Track, record, and analyze specimen details for accurate diagnostics and seamless integration with healthcare systems.",
        "Specimen Management in Laboratory Information System, HL7 Specimen Data, Unilis Lab System Specimen Details, Laboratory Diagnostics and Specimen Analysis, HL7-Compliant Laboratory Systems, Specimen Tracking and Recording, LIS Features for Specimen Data, Cloud-Based Laboratory Specimen Management",
        request,
    )
    try:
        status_choices = Specimen._meta.get_field('status').choices
        speci = Specimen.objects.get(pk = id)
        context = {
            'specimen':speci,
            'status_choices':status_choices,
            'seo':seo
        }
        if request.method == "POST" and request.POST.get('_method') == "update" and speci is not None:
            speci.name = request.POST.get('name')
            speci.status = request.POST.get('status')
            if not request.user.has_perm('lis.change_specimen'):
                raise PermissionDenied("You do not have permission to change Specimen.")
            speci.save()
            messages.success(request,"Specimen Updated")
            return redirect("/specimen")
        elif request.method == "POST" and request.POST.get('_method') == "delete" and speci is not None:
            if not request.user.has_perm('lis.delete_specimen'):
                raise PermissionDenied("You do not have permission to delete Specimen.")
            speci.delete()
            messages.success(request,"Deleted")
            return redirect("/specimen")
    except Exception as e:
        messages.error(request,str(e))
        return redirect("/specimen")
    return render(request,template_name="lis/partials/specimen/update.html",context=context)

####

def test(request):
    seo = get_seo_context(
        "Unilis | HL7 Laboratory Information System",
        "Optimize your laboratory operations with the HL7-compliant Unilis Laboratory Information System. Manage patient records, blood test data, HL7 format integration, and generate accurate diagnostic reports seamlessly with cloud-based storage.",
        "HL7 Laboratory Information System, Unilis LIS Features, Laboratory Data Management, HL7 Medical Data Reporting, Blood Test Data Analysis, Cloud-Based Laboratory System, HL7 Data Integration, Laboratory Patient Record Management, Diagnostic Test Reporting System",
        request,
    )

    tests = Test.objects.all()
    context = {
        'tests' : tests,
        'seo':seo
    }
    return render(request,template_name="lis/test.html",context=context)

def test_create(request):
    
    seo = get_seo_context(
        "Unilis | HL7 Laboratory Information System",
        "Optimize your laboratory operations with the HL7-compliant Unilis Laboratory Information System. Manage patient records, blood test data, HL7 format integration, and generate accurate diagnostic reports seamlessly with cloud-based storage.",
        "HL7 Laboratory Information System, Unilis LIS Features, Laboratory Data Management, HL7 Medical Data Reporting, Blood Test Data Analysis, Cloud-Based Laboratory System, HL7 Data Integration, Laboratory Patient Record Management, Diagnostic Test Reporting System",
        request,
    )

    try:
        type_choices = Test._meta.get_field('test_type').choices
        categorys = Category.objects.filter(status='active')
        specimens = Specimen.objects.filter(status='active')
        code = "TEST-" + f"{Test.objects.all().count() + 1:03}"

        if request.method == "POST" :
            name = request.POST.get('name')
            desc = request.POST.get('desc')
            amount = request.POST.get('charges')
            test_type = request.POST.get('type')
            category = Category.objects.get(pk = request.POST.get('category'))
            specimen = Specimen.objects.get(pk = request.POST.get('specimen'))
            interpretation = request.POST.get('interpretation')

            test = Test.objects.create(
                code = code,
                name = name,
                description = desc,
                charges = amount,
                test_type = test_type,
                category = category,
                specimen = specimen,
                interpretation = interpretation
            )
            if test is not None:
                messages.success(request,"Test Created")
            return redirect('/test')
    except Exception as e:
        messages.error(request,str(e))
        return redirect("/test")
    context = {
        'type_choices':type_choices,
        'categorys':categorys,
        'specimens':specimens,
        'code':code,
        'seo':seo
    }
    return render(request,template_name="lis/partials/test/create.html",context=context)

def test_update(request,id):
    try:
        type_choices = Test._meta.get_field('test_type').choices
        categorys = Category.objects.filter(status='active')
        specimens = Specimen.objects.filter(status='active')

        test = Test.objects.get(pk = id)

        if request.method == "POST" and request.POST.get('_method') == "update" and test is not None:
            test.name = request.POST.get('name')
            test.description = request.POST.get('desc')
            test.charges = request.POST.get('charges')
            test.test_type = request.POST.get('type')
            test.category = Category.objects.get(pk = request.POST.get('category'))
            test.specimen = Specimen.objects.get(pk = request.POST.get('specimen'))
            test.interpretation = request.POST.get('interpretation')
            if not request.user.has_perm('lis.change_test'):
                raise PermissionDenied("You do not have permission to change Test.")
            test.save()
            messages.success(request,"Test Updated")
            return redirect("/test")
        elif request.method == "POST" and request.POST.get('_method') == "delete":
            if not request.user.has_perm('lis.delete_test'):
                raise PermissionDenied("You do not have permission to delete Test.")
            test.delete()
            messages.success(request,"Deleted")
            return redirect("/test")
        
        context = {
            'type_choices':type_choices,
            'categorys':categorys,
            'specimens':specimens,
            'test':test
        }
    except Exception as e:
        messages.error(request,str(e))
        return redirect("/test")
    return render(request,template_name="lis/partials/test/update.html",context=context)

####

def test_particular(request,id):
    seo = get_seo_context(
        "Unilis | HL7 Laboratory Information System",
        "Optimize your laboratory operations with the HL7-compliant Unilis Laboratory Information System. Manage patient records, blood test data, HL7 format integration, and generate accurate diagnostic reports seamlessly with cloud-based storage.",
        "HL7 Laboratory Information System, Unilis LIS Features, Laboratory Data Management, HL7 Medical Data Reporting, Blood Test Data Analysis, Cloud-Based Laboratory System, HL7 Data Integration, Laboratory Patient Record Management, Diagnostic Test Reporting System",
        request,
    )
    try:
        units = Unit.objects.filter(status='active')
        test = Test.objects.get(pk = id)
        particulars = TestParticular.objects.filter(test=test)
        if request.method == "POST" and request.POST.get('_method') == "create" and test is not None:
            particular = request.POST.get('particular')
            unit = Unit.objects.get(pk = request.POST.get('unit'))
            mlv = request.POST.get('mlv')
            mhv = request.POST.get('mhv')
            flv = request.POST.get('flv')
            fhv = request.POST.get('fhv')
            plv = request.POST.get('plv')
            phv = request.POST.get('phv')
            clv = request.POST.get('clv')
            chv = request.POST.get('chv')
            is_ref = True if request.POST.get('is_ref') else False
            reference = request.POST.get('referrence')
            obj = TestParticular.objects.create(
                test=test,
                particular = particular,
                unit = unit,
                mlv = mlv,
                mhv = mhv,
                flv = flv,
                fhv = fhv,
                plv = plv,
                phv = phv,
                clv = clv,
                chv = chv,
                is_ref = is_ref,
                reference = reference
            )
            messages.success(request,"Particular Added")
            return redirect(f"/test_particular/{id}")
        elif request.method == "POST" and request.POST.get("_method") == "delete" and test is not None:
            pid = request.POST.get('pid')
            tp = TestParticular.objects.get(pk = pid)
            if not request.user.has_perm('lis.delete_testparticular'):
                raise PermissionDenied("You do not have permission to delete Particular.")
            tp.delete()
            messages.success(request,"Deleted")
            return redirect(f"/test_particular/{id}")
    except Exception as e:
        messages.error(request,str(e))
        return redirect(f'/test')
    context = {
        'units':units,
        'particulars':particulars,
        'seo':seo
    }
    return render(request,template_name="lis/test_particular.html",context=context)

def test_particular_update(request,id):
    seo = get_seo_context(
        "Unilis | HL7 Laboratory Information System",
        "Optimize your laboratory operations with the HL7-compliant Unilis Laboratory Information System. Manage patient records, blood test data, HL7 format integration, and generate accurate diagnostic reports seamlessly with cloud-based storage.",
        "HL7 Laboratory Information System, Unilis LIS Features, Laboratory Data Management, HL7 Medical Data Reporting, Blood Test Data Analysis, Cloud-Based Laboratory System, HL7 Data Integration, Laboratory Patient Record Management, Diagnostic Test Reporting System",
        request,
    )
    try:
        particular = TestParticular.objects.get(pk = id)
        units = Unit.objects.filter(status='active')
        if request.method == "POST" and request.POST.get('_method') == "update" and particular is not None:
            particular.particular = request.POST.get('particular')
            particular.unit = Unit.objects.get(pk = request.POST.get('unit'))
            particular.mlv = request.POST.get('mlv')
            particular.mhv = request.POST.get('mhv')
            particular.flv = request.POST.get('flv')
            particular.fhv = request.POST.get('fhv')
            particular.plv = request.POST.get('plv')
            particular.phv = request.POST.get('phv')
            particular.clv = request.POST.get('clv')
            particular.chv = request.POST.get('chv')
            particular.is_ref = True if request.POST.get('is_ref') else False
            particular.reference = request.POST.get('referrence')
            if not request.user.has_perm('lis.change_testparticular'):
                raise PermissionDenied("You do not have permission to change Particular.")
            particular.save()
            messages.success(request,"Particular Updated")
            return redirect(f'/test_particular/{particular.test.id}')
        context = {
            'particular':particular,
            'units':units,
            'seo':seo
        }
    except Exception as e:
        messages.error(request,str(e))
        return  redirect(f'/test')
    return render(request,template_name="lis/partials/particular/update.html",context=context)

####

def invoice_list(request):
    seo = get_seo_context(
        "Unilis | Invoice Management",
        "Manage invoices efficiently with the HL7-compliant Unilis Laboratory Information System. Streamline billing processes, integrate patient records, and ensure accurate financial reporting for healthcare facilities.",
        "Invoice Management in Laboratory Information System, HL7 Invoice Integration, Unilis Lab System Invoicing, Healthcare Billing Automation, Laboratory Information System (LIS) Invoicing Features, Cloud-Based Laboratory Billing, HL7-Compliant Financial Reporting, Patient Billing in Laboratory Systems",
        request,
    )

    invoices = Invoice.objects.filter(status='active')
    context = {
        'invoices':invoices,
        'seo':seo
    }
    return render(request,template_name="lis/invoice-list.html",context=context)

def invoice(request):
    seo = get_seo_context(
        "Unilis | Invoice Management",
        "Manage invoices efficiently with the HL7-compliant Unilis Laboratory Information System. Streamline billing processes, integrate patient records, and ensure accurate financial reporting for healthcare facilities.",
        "Invoice Management in Laboratory Information System, HL7 Invoice Integration, Unilis Lab System Invoicing, Healthcare Billing Automation, Laboratory Information System (LIS) Invoicing Features, Cloud-Based Laboratory Billing, HL7-Compliant Financial Reporting, Patient Billing in Laboratory Systems",
        request,
    )
    try:
        gender_choices = Patient._meta.get_field('gender').choices
        period_chocies = Patient._meta.get_field('period').choices
        blood_choices = BloodGroup.objects.filter(status='active')
        tests = Test.objects.filter(status='active')
        doctor_choices = Doctor.objects.filter(status='active')
        invoice_code = "INV" + f"{len(Invoice.objects.all())+1:03}"
        patient_code = "HACL" + f"{len(Patient.objects.all())+1:03}"
        machine =MachineSettings.objects.last()

        tp = None

        if 'tests' in request.session:
            test_ids = [ i['id'] for i in request.session['tests']]
            tp = TestParticular.objects.filter(status='active',test__in=test_ids)

        context = {
            'gender_choices':gender_choices,
            'period_choices':period_chocies,
            'blood_choices':blood_choices,
            'doctor_choices':doctor_choices,
            'tests':tests,
            'tp':tp,
            'invoice_code':invoice_code,
            'patient_code':patient_code,
            'machine':machine,
            'seo':seo
        }
        
        if request.method == "POST" and request.POST.get("_method") == "save_patient":
            request.session['created_at'] = request.POST.get('created_at')
            request.session['invoice_no'] = request.POST.get('invoice_no')
            request.session['code'] = request.POST.get('code')
            request.session['blood'] = int(request.POST.get('blood',1))
            request.session['patient_name'] = request.POST.get('patient_name')
            request.session['mobileno'] = request.POST.get('mobileno')
            request.session['whatsapp'] = request.POST.get('whatsapp')
            request.session['email'] = request.POST.get('email')
            request.session['gender'] = request.POST.get('gender')
            request.session['dob'] = request.POST.get('dob')
            request.session['age'] = request.POST.get('age')
            request.session['period'] = request.POST.get('period')
            request.session['doctor'] = int(request.POST.get('doctor',1))
            request.session['tests'] = []
            request.session['subtotal'] = 0
            request.session['discount'] = 0
            request.session['tax'] = 0
            request.session['grandtotal'] = 0
            messages.success(request,"Patient Details Saved")
            print(request.session['doctor'])
            return redirect("/invoice")
        elif request.method == "POST" and request.POST.get('_method') == "add_test":
            test = Test.objects.get(pk = request.POST.get('test'))

            if test.id not in [t['id'] for t in request.session['tests']]:  # Avoid duplicates
                request.session['tests'].append({'id': test.id, 'name': test.name, 'charges': str(test.charges)})

            request.session['subtotal'] = reduce(lambda acc, item: acc + float(item['charges']), request.session['tests'], 0)

            discount_percent = float(request.POST.get('discount', 0))
            tax_percent = float(request.POST.get('tax', 0))
            request.session['discount'] = discount_percent
            request.session['tax'] = tax_percent            

            discount_amount = float(request.session['subtotal']) * (discount_percent / 100)
            tax_amount = float(request.session['subtotal']) * (tax_percent / 100)

            request.session['grandtotal'] = float(request.session['subtotal']) - discount_amount + tax_amount

            request.session.modified = True
            messages.success(request, "Test Added")
            return redirect("/invoice")
        elif request.method == "POST" and request.POST.get('_method') == "remove_test":
            index = request.POST.get('index')
            request.session['tests'].pop(int(index))

            request.session['subtotal'] = reduce(lambda acc, item: acc + float(item['charges']), request.session['tests'], 0)

            discount_percent = float(request.POST.get('discount', 0))
            tax_percent = float(request.POST.get('tax', 0))
            request.session['discount'] = discount_percent
            request.session['tax'] = tax_percent            

            discount_amount = float(request.session['subtotal']) * (discount_percent / 100)
            tax_amount = float(request.session['subtotal']) * (tax_percent / 100)

            request.session['grandtotal'] = float(request.session['subtotal']) - discount_amount + tax_amount

            request.session.modified = True
            messages.success(request, "Test Removed")
            return redirect("/invoice")
        elif request.method == "POST" and request.POST.get('_method') == "finish":
            patient_name = request.POST.get('patient_name')
            code = request.POST.get('code')
            mobileno = request.POST.get('mobileno')
            whatsapp = request.POST.get('whatsapp')
            email = request.POST.get('email')
            gender = request.POST.get('gender')
            dob = request.POST.get('dob')
            age = request.POST.get('age')
            period = request.POST.get('period')
            blood = BloodGroup.objects.get(pk = request.POST.get('blood'))

            patient = Patient.objects.create(
                code = code,
                name = patient_name,
                contact = mobileno,
                email = email,
                gender = gender,
                dob = dob,
                age = age,
                period = period,
                blood = blood
            )

            if patient is None :
                messages.error(request,"Patient Registeration Failed !")
                return redirect("/invoice")

            doctor = Doctor.objects.get(pk = request.POST.get('doctor'))
            invoice_date = request.POST.get('created_at')
            invoice_no = request.POST.get('invoice_no')
            subtotal = request.POST.get('subtotal',0.00)
            discount = request.POST.get('discount',0)
            tax = request.POST.get('tax',0)
            grandtotal = request.POST.get('grandtotal',0)
            tests_taken = request.POST.getlist('tests_taken',[])

            results = request.POST.getlist('result',[])
            pid = request.POST.getlist('pid',[])

            invoice, created = Invoice.objects.update_or_create(
                invocice_no=invoice_no,  # Condition to check for existing object
                defaults={
                    'invoice_date': invoice_date,
                    'patient': patient,
                    'doctor': doctor,
                    'subtotal': subtotal,
                    'tax': tax,
                    'discount': discount,
                    'grandtotal': grandtotal,
                    'tests_taken': tests_taken,
                }
            )


            if invoice is  None:
                messages.error(request,"Failed To Create Invoice")
                return redirect("/invoice")

            if len(pid) != len(results):
                messages.error(request,"Check Machine Parameters")
                return redirect("/invoice")
            
            for p,v in zip(pid,results):
                v = v if v != "" else 0 or 0
                tp = TestParticular.objects.get(pk = p)
                TestResult.objects.create(
                    invoice = invoice,
                    particular = tp,
                    result = v
                )
            else:
                print("Machine Results Saved")
                for key in list(request.session.keys()):
                    if key == "_auth_user_id" or key == "_auth_user_backend" or key == "_auth_user_hash":
                        continue
                    del request.session[key]
                messages.success(request,"Machine Results Saved")
            return redirect("/invoice")
    except Exception as e:
        messages.error(request,str(e))
    return render(request,template_name="lis/invoice.html",context=context)

def invoice_update(request,id):
    seo = get_seo_context(
        "Unilis | Invoice Management",
        "Manage invoices efficiently with the HL7-compliant Unilis Laboratory Information System. Streamline billing processes, integrate patient records, and ensure accurate financial reporting for healthcare facilities.",
        "Invoice Management in Laboratory Information System, HL7 Invoice Integration, Unilis Lab System Invoicing, Healthcare Billing Automation, Laboratory Information System (LIS) Invoicing Features, Cloud-Based Laboratory Billing, HL7-Compliant Financial Reporting, Patient Billing in Laboratory Systems",
        request,
    )
    try:
        invoice = Invoice.objects.get(pk = id)
        gender_choices = Patient._meta.get_field('gender').choices
        period_chocies = Patient._meta.get_field('period').choices
        blood_choices = BloodGroup.objects.filter(status='active')
        doctor_choices = Doctor.objects.filter(status='active')
        tests_choices = Test.objects.filter(status='active')
        tests_taken = [Test.objects.get(pk = t) for t in invoice.tests_taken]
        tr = TestResult.objects.filter(invoice = invoice)
        machine =MachineSettings.objects.last()

        context = {
            'invoice':invoice,
            'machine':machine,
            'gender_choices':gender_choices,
            'period_choices':period_chocies,
            'blood_choices':blood_choices,
            'doctor_choices':doctor_choices,
            'tests_choices':tests_choices,
            'tests_taken':tests_taken,
            'tr':tr,
            'seo':seo
        }
        
        if request.method == "POST" and request.POST.get("_method") == "save_patient":
            invoice.patient.name = request.POST.get('patient_name')
            invoice.patient.contact = request.POST.get('mobileno')
            invoice.patient.email = request.POST.get('email')
            invoice.patient.gender = request.POST.get('gender')
            invoice.patient.age = request.POST.get('age')
            invoice.patient.period = request.POST.get('period')
            invoice.doctor = Doctor.objects.get(pk= request.POST.get('doctor'))
            invoice.patient.blood = BloodGroup.objects.get(pk = request.POST.get('blood'))
            invoice.created_at = request.POST.get('created_at')
            if not request.user.has_perm('lis.change_invoice'):
                raise PermissionDenied("You do not have permission to change Invoice.")
            invoice.save()
            messages.success(request,"Patient Details Updated")
        elif request.method == "POST" and request.POST.get('_method') == "remove_test":
            index = request.POST.get('index',0)
            
            tp = TestParticular.objects.filter(test__id__in=invoice.tests_taken)
            if not request.user.has_perm('lis.delete_testresult'):
                raise PermissionDenied("You do not have permission to delete TestResult.")
            for item in tp:
                TestResult.objects.filter(invoice=invoice, particular=item).delete()
            else:
                messages.success(request,"Machine Parameters Deleted")

            invoice.tests_taken.pop(int(index))
            tests_taken.pop(int(index))

            invoice.subtotal = reduce(lambda acc, item: acc + float(item.charges), tests_taken, 0)
            invoice.tax = float(request.POST.get('tax',0))
            invoice.discount = float(request.POST.get('discount',0))

            discount_amt = invoice.subtotal * (invoice.discount / 100)
            tax_amt = invoice.subtotal * (invoice.tax / 100)
            invoice.grandtotal = invoice.subtotal + tax_amt - discount_amt

            if not request.user.has_perm('lis.change_invoice'):
                raise PermissionDenied("You do not have permission to change Invoice.")
            invoice.save()
            
            messages.success(request,"Test Removed")
        elif request.method == "POST" and request.POST.get("_method") == "add_test":
            if request.POST.get('test') in invoice.tests_taken:
                messages.error(request,"Test Already Exists")
            else:
                invoice.tests_taken.append(request.POST.get('test'))
                tests_taken.append(Test.objects.get(pk = request.POST.get('test')))

                testparticulars = TestParticular.objects.filter(test = Test.objects.get(pk = request.POST.get('test')))
                for tp in testparticulars:
                    TestResult.objects.create(invoice = invoice,particular = tp,result = 0)
                else:
                    messages.success(request,"Machine Parameters Added")

                invoice.subtotal = reduce(lambda acc, item: acc + float(item.charges), tests_taken, 0)
                invoice.tax = float(request.POST.get('tax',0))
                invoice.discount = float(request.POST.get('discount',0))

                discount_amt = invoice.subtotal * (invoice.discount / 100)
                tax_amt = invoice.subtotal * (invoice.tax / 100)
                invoice.grandtotal = invoice.subtotal + tax_amt - discount_amt
                if not request.user.has_perm('lis.change_invoice'):
                    raise PermissionDenied("You do not have permission to change Invoice.")
                invoice.save()
                messages.success(request,"Test Added")
        elif request.method == "POST" and request.POST.get('_method') == "finish":
            result = request.POST.getlist('result')
            pid = request.POST.getlist('pid')
            if len(pid) == len(result):
                for p,v in zip(pid,result):
                    tr = TestResult.objects.get(pk = p)
                    tr.result = v
                    tr.save()
                else:
                    messages.success(request,"Machine Parameters Updated")
            else:
                messages.error(request,"Parameters And Results Mismatchs !")
        elif request.method == "POST" and request.POST.get('_method') == "delete" and invoice is not None:
            invoice.status = request.POST.get('status')
            if not request.user.has_perm('lis.change_invoice'):
                raise PermissionDenied("You do not have permission to delete Invoice.")
            invoice.save()
            messages.success(request,"Invoice Deleted")
            return redirect("/invoice_list")
    except Exception as e:
        messages.error(request,str(e))
    return render(request,template_name="lis/invoice-edit.html",context=context)

def report(request,component,id):
    if component == "view":
        try:
            invoice = Invoice.objects.get(pk = id)
            testresults = TestResult.objects.filter(invoice = invoice)
            testresults = sorted(testresults, key=lambda x: x.particular.test.name)
            tests = groupby(testresults, key=lambda x: x.particular.test)
            grouped_testresults = {test: list(items) for test, items in groupby(testresults, key=lambda x: x.particular.test)}
            context = {
                'invoice':invoice,
                'data':grouped_testresults,
            }
        except Exception as e:
            messages.error(request,str(e)) 
        return render(request,template_name="lis/partials/invoice/preview.html",context=context)
    elif component == "print":
        try:
            invoice = Invoice.objects.get(pk = id)
            context = {
                'invoice':invoice
            }
        except Exception as e:
            messages.error(request,str(e))
        return render(request,template_name="lis/partials/invoice/print.html",context=context)

def patient(request):
    seo = get_seo_context(
        "Unilis | Patient Management",
        "Streamline patient management with the HL7 Unilis Laboratory Information System. Manage patient records, appointments, medical data, and HL7-compliant reporting seamlessly for optimized healthcare services.",
        "Patient Management in Laboratory Information System, HL7 Patient Data Integration, Unilis Laboratory System Patient Records, Laboratory Information System for Healthcare, Patient Medical Data in LIS, Cloud-Based Patient Data Management, Laboratory Test Reports for Patients, HL7-Compliant Laboratory Systems",
        request,
    )

    all_patients = Patient.objects.all()
    context = {
        'patients':all_patients,
        'seo':seo,
    }
    return render(request,template_name='lis/patient.html',context=context)

def doctor(request):
    seo = get_seo_context(
        "Unilis | Doctor Dashboard",
        "Access the Doctor Dashboard in the Unilis Laboratory Information System to manage patient records, appointments, and medical test data with HL7-compliant reporting. Ensure accurate diagnostics and seamless healthcare management through integrated lab results.",
        "Doctor Dashboard in Laboratory Information System, HL7-Compliant Lab Reporting, Unilis Doctor Portal, Patient Records Management, Medical Test Data Integration, Lab Results for Doctors, Healthcare Diagnostics System, HL7 Medical Data Integration, Cloud-Based Healthcare Management",
        request,
    )

    try:
        commission_subquery = Commission.objects.filter(
            doctor_id=OuterRef('id')
        ).values('doctor_id').annotate(
            paid_commission=Sum('amount')
        ).values('paid_commission')

        doctors_with_stats = Doctor.objects.annotate(
            total_invoices=Count('doctor'),
            total_commission=Sum(
                ExpressionWrapper(
                    F('doctor__subtotal') * F('commission') / 100,  # Commission = subtotal * commission%
                    output_field=FloatField()
                )
            ),
            paid_commission = Subquery(commission_subquery,output_field=FloatField()),
        ).annotate(
            balance_commission = ExpressionWrapper(
                F('total_commission') - F('paid_commission'),
                output_field=FloatField()
            )
        )

        context = {
            'doctors':doctors_with_stats,
            'seo':seo
        }
    except Exception as e:
        messages.error(request,str(e))
    return render(request,template_name='lis/doctor.html',context=context)

def doctor_create(request):
    try:
        if request.method == "POST":
            doctor = Doctor.objects.create(
                name = request.POST.get('name','') or '',
                contact = request.POST.get('contact','') or '',
                whatsapp = request.POST.get('whatsapp','') or '',
                degree = request.POST.get('degree','') or '',
                specialization = request.POST.get('specialization','') or '',
                hospital = request.POST.get('hospital','') or '',
                address = request.POST.get('address','') or '',
                commission = request.POST.get('commission','') or 0.0
            )
            messages.success(request,"Doctor Added")
    except Exception as e:
        messages.error(request,str(e))
    return render(request,template_name='lis/partials/doctor/create.html')

def doctor_update(request,id):
    try:
        doctor = Doctor.objects.get(pk = id)
        context = {
            'doctor':doctor
        }
        if request.method == "POST" and request.POST.get('_method') == "update":
            doctor.name = request.POST.get('name','') or ''
            doctor.contact = request.POST.get('contact','') or ''
            doctor.whatsapp = request.POST.get('whatsapp','') or ''
            doctor.degree = request.POST.get('degree','') or ''
            doctor.specialization = request.POST.get('specialization','') or ''
            doctor.hospital = request.POST.get('hospital','') or ''
            doctor.address = request.POST.get('address','') or ''
            doctor.commission = request.POST.get('commission','') or 0.0
            if not request.user.has_perm('lis.change_doctor'):
                raise PermissionDenied("You do not have permission to change Doctor.")
            doctor.save()
            messages.success(request,"Doctor Updated")
        elif request.method == "POST" and request.POST.get('_method') == "delete":
            if not request.user.has_perm('lis.delete_doctor'):
                raise PermissionDenied("You do not have permission to delete Doctor.")
            doctor.delete()
            messages.success(request,"Doctor Deleted")
            return redirect('/doctor')
    except Exception as e:
        messages.error(request,str(e))
        return redirect("/doctor")
    return render(request,template_name='lis/partials/doctor/update.html',context=context)

def pay_commission(request,d_id):
    try:
        doctor = Doctor.objects.get(pk = d_id)
        if request.method == "POST" and request.POST.get("_method") == "pay":
            commission = Commission.objects.create(
                doctor = doctor,
                amount = request.POST.get('amount',0.00) or 0.00
            )
            messages.success(request,"Amount Paid")
        context = {
            'doctor':doctor,
        }
    except Exception as e:
        messages.error(request,str(e))
    return render(request,template_name='lis/partials/commission/pay.html',context = context)

def settings(request):
    try:
        machine = MachineSettings.objects.first()

        if request.method == "POST" and request.POST.get('_method') == "machine_update":
            machine.host = request.POST.get('host',"") or ""
            machine.port = request.POST.get('port','') or ''
            machine.api = request.POST.get('api','') or ''
            if not request.user.has_perm('lis.change_machinesettings'):
                raise PermissionDenied("You do not have permission to change Machine Configuration.")
            machine.save()
            messages.success(request,"Machine Configuration Updated")

        context = {
            'machine':machine
        }
    except Exception as e:
        messages.error(request,str(e))
    return render(request,template_name="lis/settings.html",context=context)

def fetch_stream(request,id):
    try:
        invoice = Invoice.objects.get(invocice_no = id)
        machine = Machine.objects.get(invoice = invoice)
        return JsonResponse({'data':json.loads(machine.json_data)},status=200)
    except Exception as e:
        return JsonResponse({'error':str(e)},status=404)

@login_not_required
@csrf_exempt
def read_from_client(request):
    try:
        print(request.POST)
        invoice, created = Invoice.objects.get_or_create(
            invocice_no = request.POST.get('invoice'),
            defaults={
                'invoice_date': datetime.now()
            }
        )
        machine, created  = Machine.objects.update_or_create(invoice = invoice , defaults={
            "raw_data":request.POST.get('hl7_msg'),
            "json_data":request.POST.get('json_msg'),
        })
        return JsonResponse({'success':'Machine Data Received'},status=200)
    except Exception as e:
        return JsonResponse({'error':str(e)},status=200)
    

def bulkmessage(request):
    table_data = []
    if request.method == 'POST' and request.FILES['csv_file']:
        csv_file = request.FILES['csv_file']
        df = pd.read_csv(csv_file)
        df['result'] = 'Pending'
        table_data = df.to_dict(orient='records')
        context = {'table_data': table_data}
        return render(request, template_name="lis/bulkmessage.html", context=context)
    return render(request, template_name="lis/bulkmessage.html")