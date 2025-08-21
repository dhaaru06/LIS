from django.db import models
from django.core.validators import MaxValueValidator,MinValueValidator


class Abbreviation(models.Model):
    word = models.TextField(max_length=255,null=False,blank=False)
    meaning = models.TextField(max_length=255,null=False,blank=False)
    status = models.CharField(
        choices=[('active','Active'),('inactive','Inactive')],
        max_length=255,
        default='active'
    )

    class Meta:
        ordering = ['-id']
    
    def get_absolute_url(self):
        return f'/abbreviation/edit/{self.id}'

    def __str__(self):
        return self.word

class BloodGroup(models.Model):
    name = models.CharField(max_length=255,null=False,blank=False)
    description = models.TextField(max_length=255,null=True,blank=True)
    status = models.CharField(
        choices=[('active','Active'),('inactive','Inactive')],
        max_length=255,
        default='active'
    )
    
    class Meta:
        ordering = ['-id']
    
    def get_absolute_url(self):
        return f'/blood/edit/{self.id}'
    
    def __str__(self):
        return self.name
    
class Unit(models.Model):
    name = models.CharField(max_length=255,null=False,blank=False)
    decription = models.TextField(max_length=255,null=False,blank=False)
    status = models.CharField(
        choices=[('active','Active'),('inactive','Inactive')],
        max_length=255,
        default='active'
    )

    class Meta:
        ordering = ['-id']
    
    def get_absolute_url(self):
        return f'/unit/edit/{self.id}'    
    
    def __str__(self):
        return self.name
    
class Vendor(models.Model):
    owner = models.CharField(max_length=255,null=True,blank=False)
    contact = models.CharField(max_length=255,null=False,blank=False)
    company_name = models.CharField(max_length=255,null=True,blank=True)
    address  = models.TextField(max_length=255,null=True,blank=True)
    status = models.CharField(
        choices=[('active','Active'),('inactive','Inactive')],
        max_length=255,
        default='active'
    )

    def __str__(self):
        return self.company_name

class Category(models.Model):
    name = models.CharField(max_length=255,null=False,blank=False)
    short_name = models.CharField(max_length=255,null=False,blank=False,unique=True)
    status = models.CharField(
        choices=[('active','Active'),('inactive','Inactive')],
        max_length=255,
        default='active'
    )
    
    class Meta:
        ordering = ['-id']
    
    def get_absolute_url(self):
        return f'/category/edit/{self.id}'  
      
    def __str__(self):
        return self.name

class Specimen(models.Model):
    name = models.CharField(max_length=255,null=False,blank=False)
    status = models.CharField(
        choices=[('active','Active'),('inactive','Inactive')],
        max_length=255,
        default='active'
    )

    class Meta:
        ordering = ['-id']
    
    def get_absolute_url(self):
        return f'/specimen/edit/{self.id}'  
    
    def __str__(self):
        return self.name

class Test(models.Model):
    name = models.CharField(max_length=255,null=False,blank=False)
    code = models.CharField(max_length=255,null=False,blank=False)
    description = models.TextField(max_length=255,null=True,blank=True)
    category = models.ForeignKey(Category,on_delete=models.CASCADE,null=False)
    charges = models.DecimalField(max_digits=10, decimal_places=2, default=0.00)
    test_type = models.CharField(
        choices=[('quantitative','Quantitative'),('qualitative','Qualitative')],
        max_length=255,
        default='quantitative'
    )
    specimen = models.ForeignKey(Specimen,on_delete=models.CASCADE,null=False)
    status = models.CharField(
        choices=[('active','Active'),('inactive','Inactive')],
        max_length=255,
        default='active'
    )
    interpretation = models.TextField(max_length=500,null=True,blank=True)


    class Meta:
        ordering = ['-id']
    
    def get_absolute_url(self):
        return f'/test/edit/{self.id}'  

    def __str__(self):
        return self.name

class TestParticular(models.Model):
    test = models.ForeignKey(Test,on_delete=models.SET_NULL,null=True)
    particular = models.CharField(max_length=255,null=False,blank=False)
    unit = models.ForeignKey(Unit,on_delete=models.CASCADE)
    mlv = models.DecimalField(max_digits=10,decimal_places=2,default=0.00)
    mhv = models.DecimalField(max_digits=10,decimal_places=2,default=0.00)
    flv = models.DecimalField(max_digits=10,decimal_places=2,default=0.00)
    fhv = models.DecimalField(max_digits=10,decimal_places=2,default=0.00)
    plv = models.DecimalField(max_digits=10,decimal_places=2,default=0.00)
    phv = models.DecimalField(max_digits=10,decimal_places=2,default=0.00)
    chv = models.DecimalField(max_digits=10,decimal_places=2,default=0.00)
    clv = models.DecimalField(max_digits=10,decimal_places=2,default=0.00)
    reference = models.TextField(max_length=500,null=True,blank=True)
    is_ref = models.BooleanField(default=False)
    status = models.CharField(
        choices=[('active','Active'),('inactive','Inactive')],
        max_length=255,
        default='active'
    )

    def __str__(self):
        return self.particular

class Patient(models.Model):
    code = models.CharField(max_length=100,null=True,blank=True)
    name = models.CharField(max_length=255,null=False,blank=False)
    contact = models.CharField(max_length=10,null=False)
    email = models.CharField(max_length=255,null=True,blank=True)
    gender = models.CharField(
        choices=[('m','Male'),('f','Female'),('others','Others')],
        max_length=100,
    )
    dob = models.DateField(null=False,blank=False)
    age = models.PositiveSmallIntegerField(validators=[MaxValueValidator(100),MinValueValidator(1)])
    period = models.CharField(
        choices=[('d','Days'),('m','Months'),('y','Years')],
        max_length=50,
        default='y'
    )
    blood = models.ForeignKey(BloodGroup,on_delete=models.SET_NULL,null=True)
    
    
    def __str__(self):
        return self.name
    
class Doctor(models.Model):
    name = models.CharField(max_length=255,null=False,blank=False)
    contact = models.CharField(max_length=10,null=False,blank=False)
    whatsapp = models.CharField(max_length=10,null=False,blank=False)
    specialization = models.CharField(max_length=255,null=True,blank=True)
    degree = models.CharField(max_length=255,null=True,blank=True)
    hospital = models.CharField(max_length=255,null=True,blank=True)
    address = models.CharField(max_length=255,null=True,blank=True)
    commission = models.DecimalField(decimal_places=2,max_digits=10,default=0.00)
    status = models.CharField(
        choices=[('active','Active'),('inactive','Inactive')],
        max_length=255,
        default='active'
    ) 
    
    class Meta:
        ordering = ['-id']
    
    def get_absolute_url(self):
        return f'/doctor/edit/{self.id}'  

    def __str__(self):
        return self.name
    
class Invoice(models.Model):
    invocice_no = models.CharField(max_length=20,null=False,blank=False)
    invoice_date = models.DateField(null=False,blank=False)
    patient = models.ForeignKey(Patient,on_delete=models.SET_NULL,null=True,related_name='patient')
    doctor = models.ForeignKey(Doctor,on_delete=models.SET_NULL,null=True,related_name='doctor')
    subtotal = models.DecimalField(decimal_places=2,max_digits=10,default=0.00)
    tax = models.DecimalField(decimal_places=2,max_digits=5,default=0.00)
    discount = models.DecimalField(decimal_places=2,max_digits=5,default=0.00)
    grandtotal = models.DecimalField(decimal_places=2,max_digits=10,default=0.00)
    tests_taken = models.JSONField(default=list)
    created_at = models.DateTimeField(auto_now_add=True, null=True, blank=True)
    status = models.CharField(
        choices=[('active','Active'),('inactive','Inactive'),('deleted','Deleted')],
        max_length=255,
        default='active'
    )


    def __str__(self):
        return self.invocice_no

class Commission(models.Model):
    doctor = models.ForeignKey(Doctor,on_delete=models.SET_NULL,related_name='c_doctor',null=True)
    amount = models.DecimalField(default=0.00,decimal_places=2,max_digits=10)
    created_at = models.DateTimeField(null=True,blank=True,auto_created=True)

    def __str__(self):
        return str(self.amount)

class TestResult(models.Model):
    invoice = models.ForeignKey(Invoice,on_delete=models.SET_NULL,null=True)
    particular = models.ForeignKey(TestParticular,on_delete=models.SET_NULL,null=True)
    result = models.CharField(max_length=500,null=True,blank=True)
    created_at = models.DateTimeField(auto_now_add=True,null=True,blank=True)

    def __str__(self):
        return f"{self.result}"
    
class Machine(models.Model):
    invoice = models.ForeignKey(Invoice,on_delete=models.SET_NULL,null=True)
    raw_data = models.TextField(null=False,blank=False)
    json_data = models.TextField(null=False,blank=False)
    created_at = models.DateTimeField(auto_now_add=True,null=True,blank=True)

class MachineSettings(models.Model):
    host = models.CharField(max_length=16,null=False,blank=False)
    port = models.CharField(max_length=4,null=False,blank=False)
    api = models.URLField(null=True,blank=True)

    def __str__(self):
        return self.host
    

class UnilisExe(models.Model):
    title = models.CharField(max_length=150,null=False,blank=False)
    version = models.CharField(max_length=10,null=False,blank=False)
    installer = models.FileField(upload_to='uploads/exe',null=True,blank=True)
    status = models.CharField(choices= [('active','Active'),('inactive','Inactive')],max_length=10,default='active')
    created_at = models.DateTimeField(auto_now_add=True,blank=True,null=True)

    def __str__(self):
        return f"{self.title} - {self.version}"