from django.contrib.auth import authenticate, get_user_model
from django.utils import timezone
from rest_framework import serializers
from rest_framework_simplejwt.exceptions import TokenError
from rest_framework_simplejwt.tokens import RefreshToken

from apps.shared.literals import ACCESS_TOKEN, REFRESH_TOKEN
from apps.shared.tasks.auth_email import send_verification_email
from apps.shared.utils.helpers import generate_tokens

User = get_user_model()


class UserSerializer(serializers.ModelSerializer):
    class Meta:
        model = User
        fields = (
            'id', 'email', 'full_name',
            'organization_name', 'superadmin_role',
            'supervisor_role', 'user_role', 'is_suspended',
            'current_sign_in_at', 'last_sign_in_at',
            'current_sign_in_ip', 'last_sign_in_ip',
            'sign_in_count', 'created_at', 'updated_at',
        )


class ShortUserSerializer(serializers.ModelSerializer):
    class Meta:
        model = User
        fields = (
            'id', 'email', 'full_name', 'organization_name',
        )


MAX_FAILED_ATTEMPTS = 5  # Set max attempts before suspension
SUSPENSION_TIME = 10  # Lock for 10 minutes after max failures (optional)

class LoginSerializer(serializers.Serializer):
    email = serializers.EmailField(required=True)
    password = serializers.CharField(required=True, write_only=True)

    def validate(self, attrs):
        email = attrs.get("email")
        password = attrs.get("password")

        user = User.objects.filter(email=email).first()
        if not user:
            raise serializers.ValidationError("Invalid login credentials.")

        # Check if account is suspended
        if user.is_suspended:
            if user.suspended_until and user.suspended_until > timezone.now():
                raise serializers.ValidationError(
                    f"Your account is locked. Try again after {user.suspended_until}."
                )
            else:
                # Unlock account if suspension time has passed
                user.is_suspended = False
                user.failed_attempts = 0
                user.suspended_until = None
                user.save()

        # Check if password is correct
        if not user.check_password(password):
            user.failed_attempts += 1  # Increment failed attempts
            if user.failed_attempts >= MAX_FAILED_ATTEMPTS:
                user.is_suspended = True
                user.suspended_until = timezone.now() + timezone.timedelta(minutes=SUSPENSION_TIME)
            user.save()
            raise serializers.ValidationError("Invalid login credentials.")

        # Reset failed attempts on successful login
        remote_addr = self.context["request"].META.get("REMOTE_ADDR", "")

        user.sign_in_count += 1
        user.last_sign_in_at = user.current_sign_in_at
        user.last_sign_in_ip = user.current_sign_in_ip
        user.current_sign_in_at = timezone.now()
        user.current_sign_in_ip = remote_addr
        user.failed_attempts = 0  # Reset failed attempts
        user.is_suspended = False
        user.suspended_until = None
        user.save()

        attrs["user"] = user
        return attrs

class RegisterUserSerializer(serializers.ModelSerializer):
    password = serializers.CharField(write_only=True)

    class Meta:
        model = User
        fields = (
            'id', 'email', 'full_name',
            'organization_name', 'password'
        )

    def create(self, validated_data):
        password = validated_data.pop('password')
        validated_data['created_at'] = timezone.now()
        validated_data['updated_at'] = timezone.now()
        validated_data['is_suspended'] = True
        validated_data['superadmin_role'] = False
        validated_data['supervisor_role'] = False
        validated_data['barclays_admin_role'] = False
        user = User(**validated_data)
        user.set_password(password)
        verification_code = user.set_email_verification_code()
        user.save()
        template_name = "emails/account_verification.html"
        # send_verification_email(
        #     verification_code=verification_code,
        #     template_name=template_name,
        #     user=user.id
        # )
        return user


class UserWithTokenSerializer(serializers.ModelSerializer):
    access_token = serializers.CharField(read_only=True)
    refresh_token = serializers.CharField(read_only=True)

    class Meta:
        model = User
        fields = (
            'id', 'email', 'full_name',
            'access_token', 'refresh_token',
            'organization_name', 'superadmin_role',
            'supervisor_role', 'user_role', 'is_suspended',
            'current_sign_in_at', 'last_sign_in_at',
            'current_sign_in_ip', 'last_sign_in_ip',
            'sign_in_count', 'created_at', 'updated_at',
        )

    def to_representation(self, user):
        ret = super().to_representation(user)

        tokens = generate_tokens(user)

        ret[ACCESS_TOKEN] = tokens['access_token']
        ret[REFRESH_TOKEN] = tokens['refresh_token']

        return ret


class LogoutSerializer(serializers.Serializer):
    refresh_token = serializers.CharField(required=True)

    def create(self, validated_data):
        token = RefreshToken(validated_data[REFRESH_TOKEN])
        token.blacklist()
        return token

    def validate_refresh_token(self, val):
        try:
            RefreshToken(val)
        except TokenError:
            raise serializers.ValidationError('Refresh token is blacklisted and cannot be used. '
                                              'Try login instead to get a new refresh token')


class AccountVerificationSerializer(serializers.Serializer):
    verification_code = serializers.IntegerField()
    email = serializers.EmailField(required=True)

    def verify(self, validated_data):
        verification_code = validated_data['verification_code']
        email = validated_data['email']

        try:
            user = User.objects.get(
                email=email,
                confirmation_token=verification_code,
                is_suspended=True
            )
            user.confirmed_at = timezone.now()
            user.is_suspended = False
            user.save()
        except User.DoesNotExist:
            raise serializers.ValidationError('Invalid email or verification code')

        return user


class ResendVerificationCodeSerializer(serializers.Serializer):
    email = serializers.EmailField(required=True)

    def create(self, validated_data):
        email = validated_data['email']

        try:
            user = User.objects.get(email=email)
            verification_code = user.set_email_verification_code()
            user.save()

            # send_verification_email(
            #     verification_code=verification_code,
            #     template_name="emails/account_verification.html",
            #     user=user.id
            # )
        except User.DoesNotExist:
            raise serializers.ValidationError('User with this email does not exist or is suspended')

        return user


class UpdateAccountSerializer(serializers.ModelSerializer):
    class Meta:
        model = User
        fields = (
            'full_name', 'email', 'organization_name',
        )


class UpdatePasswordSerializer(serializers.Serializer):
    old_password = serializers.CharField(required=True)
    new_password = serializers.CharField(required=True)

    def validate(self, attrs):
        user = self.instance
        if not user.check_password(attrs.get('old_password')):
            raise serializers.ValidationError('The old password is invalid')
        return attrs

    def update(self, instance, validated_data):
        instance.set_password(validated_data['new_password'])
        instance.save()
        return instance


class ForgotPasswordSerializer(serializers.Serializer):
    email = serializers.EmailField(required=True)

    def create(self, validated_data):
        email = validated_data['email']

        try:
            user = User.objects.get(email=email, is_suspended=False)
            verification_code = user.set_email_verification_code()
            user.save()
            template_name = "emails/forgot_password.html"
            # send_verification_email(
            #     verification_code=verification_code,
            #     template_name=template_name,
            #     user=user.id
            # )
        except User.DoesNotExist:
            raise serializers.ValidationError('User with this email does not exist or is suspended')

        return user


class ResetPasswordSerializer(serializers.Serializer):
    email = serializers.EmailField(required=True)
    verification_code = serializers.IntegerField(required=True)
    new_password = serializers.CharField(required=True)

    def validate(self, attrs):
        email = attrs['email']
        verification_code = attrs['verification_code']

        try:
            user = User.objects.get(
                email=email,
                confirmation_token=verification_code,
                is_suspended=False
            )
            attrs['user'] = user
            return attrs
        except User.DoesNotExist:
            raise serializers.ValidationError('Invalid email or verification code')

    def create(self, validated_data):
        user = validated_data['user']
        user.set_password(validated_data['new_password'])
        user.confirmation_token = None  # Clear the token after use
        user.save()
        return user
