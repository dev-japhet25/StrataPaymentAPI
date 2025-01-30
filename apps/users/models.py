import random
from typing import Optional

import bcrypt
from django.contrib import admin
from django.contrib.auth.models import AbstractBaseUser, BaseUserManager
from django.db import models
from django.utils import timezone


class UserManager(BaseUserManager):
    def create_user(self, email: str, password: Optional[str] = None, **extra_fields) -> 'User':
        if not email:
            raise ValueError('The Email field must be set')
        email = self.normalize_email(email)
        user = self.model(email=email, **extra_fields)
        if password:
            user.set_password(password)
        user.save(using=self._db)
        return user

    def create_superuser(self, email: str, password: Optional[str] = None, **extra_fields) -> 'User':
        extra_fields.setdefault('superadmin_role', True)
        return self.create_user(email, password, **extra_fields)


class User(AbstractBaseUser):
    """
    Rails-compatible user model for Django.
    NOTE: 'encrypted_password' is the actual password field stored in DB.
    """

    id = models.BigAutoField(primary_key=True)
    email = models.EmailField(unique=True)
    encrypted_password = models.CharField(max_length=255)
    reset_password_token = models.CharField(unique=True, blank=True, null=True)
    reset_password_sent_at = models.DateTimeField(blank=True, null=True)
    remember_created_at = models.DateTimeField(blank=True, null=True)
    sign_in_count = models.IntegerField(default=0)
    current_sign_in_at = models.DateTimeField(blank=True, null=True)
    last_sign_in_at = models.DateTimeField(blank=True, null=True)
    deleted_at = models.DateTimeField(blank=True, null=True)
    current_sign_in_ip = models.CharField(max_length=255, blank=True, null=True)
    last_sign_in_ip = models.CharField(max_length=255, blank=True, null=True)
    confirmation_token = models.CharField(max_length=255, blank=True, null=True)
    confirmed_at = models.DateTimeField(blank=True, null=True)
    confirmation_sent_at = models.DateTimeField(blank=True, null=True)
    unconfirmed_email = models.CharField(max_length=255, blank=True, null=True)
    failed_attempts = models.IntegerField(default=0)
    unlock_token = models.CharField(max_length=255, blank=True, null=True)
    locked_at = models.DateTimeField(blank=True, null=True)
    created_at = models.DateTimeField()
    updated_at = models.DateTimeField()
    organization_name = models.CharField(max_length=255)
    superadmin_role = models.BooleanField(blank=True, null=True)
    supervisor_role = models.BooleanField(blank=True, null=True)
    user_role = models.BooleanField(blank=True, null=True)
    full_name = models.CharField(max_length=255, blank=True, null=True)
    is_suspended = models.BooleanField(blank=True, null=True)
    barclays_admin_role = models.BooleanField(blank=True, null=True)
    is_active = models.BooleanField(default=True)
    last_login = models.DateTimeField(db_column='last_sign_in_at', blank=True, null=True)
    is_superuser = property(lambda self: self.superadmin_role)


    # Remove Django's default password field to avoid conflicts
    password = None

    # Django requires these attributes
    USERNAME_FIELD = 'email'
    REQUIRED_FIELDS = ['full_name', 'organization_name']

    objects = UserManager()

    class Meta:
        db_table = 'user_users'  # Rails table name

    @property
    def is_staff(self) -> bool:
        return bool(self.superadmin_role)

    @property
    def is_superuser(self) -> bool:
        return bool(self.superadmin_role)

    @property
    def is_active(self) -> bool:
        return not bool(self.is_suspended)

    def has_perm(self, perm, obj=None) -> bool:
        return self.is_staff

    def has_module_perms(self, app_label) -> bool:
        return self.is_staff

    @property
    def last_login(self):
        return self.last_sign_in_at

    @last_login.setter
    def last_login(self, value):
        self.last_sign_in_at = value

    def check_password(self, raw_password: str) -> bool:
        """
        Validate a raw password against the stored Rails-compatible bcrypt hash.
        """
        if not self.encrypted_password:
            return False
        return bcrypt.checkpw(
            raw_password.encode('utf-8'),
            self.encrypted_password.encode('utf-8')
        )

    def set_password(self, raw_password: str) -> None:
        """
        Hash a raw password with bcrypt and store it in encrypted_password.
        """
        hashed = bcrypt.hashpw(raw_password.encode('utf-8'), bcrypt.gensalt())
        self.encrypted_password = hashed.decode('utf-8')
        self.save()

    def set_email_verification_code(self):
        self.confirmation_token = random.randint(100000, 999999)
        self.confirmation_sent_at = timezone.now()
        self.save()
        return self.confirmation_token

    def set_is_verified(self):
        self.confirmed_at = timezone.now()
        self.save()


@admin.register(User)
class UserAdmin(admin.ModelAdmin):
    """
    Basic admin registration to let you log in and manage users.
    """
    list_display = ('email', 'full_name', 'superadmin_role', 'is_suspended')
    search_fields = ('email', 'full_name')
    readonly_fields = ('created_at', 'updated_at', 'last_sign_in_at')
