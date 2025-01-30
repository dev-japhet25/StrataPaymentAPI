from drf_yasg import openapi
from drf_yasg.utils import swagger_auto_schema

from .serializers import (AccountVerificationSerializer, ForgotPasswordSerializer, LoginSerializer, LogoutSerializer,
                          RegisterUserSerializer, ResendVerificationCodeSerializer, ResetPasswordSerializer,
                          UpdateAccountSerializer, UserWithTokenSerializer)


def add_swagger_to_user_auth_viewset(viewset_cls):
    viewset_cls.login = swagger_auto_schema(
        operation_description="Authenticates a user and returns a token upon successful login.",
        request_body=LoginSerializer,
        responses={200: UserWithTokenSerializer, 401: 'Invalid login credentials'}
    )(viewset_cls.login)

    viewset_cls.logout = swagger_auto_schema(
        operation_description="Blacklist token on logout.",
        request_body=LogoutSerializer,
        responses={200: openapi.Schema(
            type=openapi.TYPE_OBJECT,
            properties={
                'detail': openapi.Schema(type=openapi.TYPE_STRING, description='Logout successful'),
            }
        ), 400: 'Invalid request'}
    )(viewset_cls.logout)

    viewset_cls.register = swagger_auto_schema(
        operation_description="Create a user account details.",
        request_body=RegisterUserSerializer,
        responses={200: UpdateAccountSerializer, 400: 'Invalid data'}
    )(viewset_cls.register)

    viewset_cls.update_account = swagger_auto_schema(
        operation_description="Update user account details.",
        request_body=UpdateAccountSerializer,
        responses={200: openapi.Schema(
            type=openapi.TYPE_OBJECT,
            properties={
                'detail': openapi.Schema(type=openapi.TYPE_STRING, description="User registered successfully!"),
            }
        ), 400: 'Invalid data'}
    )(viewset_cls.update_account)

    viewset_cls.verify_account = swagger_auto_schema(
        operation_description="Verify a user account with a verification code.",
        request_body=AccountVerificationSerializer,
        responses={200: UserWithTokenSerializer, 400: 'Invalid data'}
    )(viewset_cls.verify_account)

    viewset_cls.resend_verification_code = swagger_auto_schema(
        operation_description="Resend a verification code to the user's email.",
        request_body=ResendVerificationCodeSerializer,
        responses={200: openapi.Schema(
            type=openapi.TYPE_OBJECT,
            properties={
                'detail': openapi.Schema(type=openapi.TYPE_STRING, description='Verification code resent successfully'),
            }
        ), 400: 'Invalid data'}
    )(viewset_cls.resend_verification_code)

    viewset_cls.forgot_password = swagger_auto_schema(
        operation_description="Send password reset instructions to the user's email.",
        request_body=ForgotPasswordSerializer,
        responses={200: openapi.Schema(
            type=openapi.TYPE_OBJECT,
            properties={
                'detail': openapi.Schema(type=openapi.TYPE_STRING,
                                         description='Password reset instructions sent successfully'),
            }
        ), 400: 'Invalid data'}
    )(viewset_cls.forgot_password)

    viewset_cls.reset_password = swagger_auto_schema(
        operation_description="Reset the user's password using a verification code.",
        request_body=ResetPasswordSerializer,
        responses={200: openapi.Schema(
            type=openapi.TYPE_OBJECT,
            properties={
                'detail': openapi.Schema(type=openapi.TYPE_STRING, description='Password reset successfully'),
            }
        ), 400: 'Invalid data'}
    )(viewset_cls.reset_password)

    return viewset_cls
