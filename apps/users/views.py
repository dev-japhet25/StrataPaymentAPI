from django.contrib.auth import get_user_model, logout as user_logout
from rest_framework import status, viewsets
from rest_framework.decorators import action
from rest_framework.permissions import AllowAny, IsAuthenticated
from rest_framework.response import Response

from apps.shared.general_response import GENERAL_SUCCESS_RESPONSE
from apps.users.serializers import AccountVerificationSerializer, ForgotPasswordSerializer, LoginSerializer, \
    LogoutSerializer, RegisterUserSerializer, ResendVerificationCodeSerializer, ResetPasswordSerializer, \
    UpdateAccountSerializer, \
    UpdatePasswordSerializer, UserSerializer, UserWithTokenSerializer
from apps.users.swagger import add_swagger_to_user_auth_viewset

# from django.shortcuts import render
User = get_user_model()


@add_swagger_to_user_auth_viewset
class UserAuthViewSet(viewsets.GenericViewSet):
    serializer_class = UserWithTokenSerializer
    queryset = User.objects.filter(is_suspended=False)

    def get_permissions(self):
        """
        Instantiates and returns the list of permissions that this view requires.
        """
        if self.action in ["update_password", "update_account", 'logout']:
            return [IsAuthenticated()]
        return [AllowAny()]

    @action(detail=False, methods=['POST'])
    def login(self, request):
        """
        Authenticates a user and returns a token upon successful login.
        """
        try:
            serializer = LoginSerializer(data=request.data, context={'request': request})
            if serializer.is_valid():
                user = serializer.validated_data['user']
                return Response(UserWithTokenSerializer(user).data, status=status.HTTP_200_OK)
            return Response(serializer.errors, status=status.HTTP_401_UNAUTHORIZED)
        except Exception as error:
            return Response('Sorry an error occured', status=500)

    @action(detail=False, methods=['POST'])
    def logout(self, request):
        """
        Blacklist token on logout.
        """
        serializer = LogoutSerializer(data=request.data)
        if serializer.is_valid():
            serializer.save()
            user_logout(request)
            return Response(GENERAL_SUCCESS_RESPONSE, status=status.HTTP_200_OK)
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)

    @action(detail=False, methods=['POST'])
    def register(self, request):
        serializer = RegisterUserSerializer(data=request.data)
        if serializer.is_valid():
            user = serializer.save()
            return Response(
                {"message": "User registered successfully!", "user": serializer.data},
                status=status.HTTP_201_CREATED,
            )
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)

    @action(detail=False, methods=['PUT'])
    def update_account(self, request):
        serializer = UpdateAccountSerializer(self.request.user, data=request.data, partial=True)
        if serializer.is_valid():
            user = serializer.save()
            return Response(UserSerializer(user).data, status=status.HTTP_200_OK)
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)

    @action(detail=False, methods=['POST'])
    def verify_account(self, request):
        serializer = AccountVerificationSerializer(data=request.data)
        if serializer.is_valid():
            user = serializer.verify(serializer.validated_data)
            return Response(UserWithTokenSerializer(user).data, status=status.HTTP_200_OK)
            # context = {
            #     'user_fullname': "Kenneth Owusu",
            #     'verification_code': "35467",
            #     'user_email': user.email,
            #     'verification_url': f"https://app.mybusinesspay.com/{5675785}",
            # }
            # return render(request, 'emails/account_verification.html', context)
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)

    @action(detail=False, methods=['POST'])
    def resend_verification_code(self, request):
        serializer = ResendVerificationCodeSerializer(data=request.data)
        if serializer.is_valid():
            serializer.save()
            return Response({'detail': 'Verification code resent successfully'}, status=status.HTTP_200_OK)
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)

    @action(detail=False, methods=['PATCH'])
    def update_password(self, request, pk=None):
        """
        Update user's password.
        """
        user = self.request.user
        serializer = UpdatePasswordSerializer(instance=user, data=request.data)
        if serializer.is_valid():
            user = serializer.save()
            return Response(GENERAL_SUCCESS_RESPONSE, status=status.HTTP_200_OK)
        return Response(serializer.errors, status=status.HTTP_401_UNAUTHORIZED)

    @action(detail=False, methods=['POST'])
    def forgot_password(self, request):
        serializer = ForgotPasswordSerializer(data=request.data)
        if serializer.is_valid():
            serializer.save()
            return Response({'detail': 'Password reset instructions sent successfully'}, status=status.HTTP_200_OK)
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)

    @action(detail=False, methods=['POST'])
    def reset_password(self, request):
        serializer = ResetPasswordSerializer(data=request.data)
        if serializer.is_valid():
            serializer.save()
            return Response({'detail': 'Password reset successfully'}, status=status.HTTP_200_OK)
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)
