from django.urls import path, include
from rest_framework.routers import DefaultRouter

from apps.users.views import UserAuthViewSet

router = DefaultRouter(trailing_slash=False)
router.register(r'users', UserAuthViewSet, basename='users')


urlpatterns = [
    path('', include(router.urls)),
]
