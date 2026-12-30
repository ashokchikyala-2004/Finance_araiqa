import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart' hide Response;

import '../../helpers/secure_store.dart';
import '../../helpers/shared_preferences.dart';
import '../../helpers/flutter_toast.dart';
import '../../repositories/auth/auth_repository.dart';
import '../../routes/app_routes.dart';

class LoginController extends GetxController {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final isPasswordVisible = false.obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;

  final AuthRepository _authRepository = AuthRepository();
  final FlutterSecureStore _secureStore = FlutterSecureStore();

  void togglePasswordVisibility() {
    isPasswordVisible.toggle();
  }

  Future<void> login() async {
    final username = usernameController.text.trim();
    final password = passwordController.text;

    if (username.isEmpty) {
      errorToast('Please enter your username.');
      return;
    }
    if (password.isEmpty) {
      errorToast('Please enter your password.');
      return;
    }

    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _authRepository.postLogin({
        'username': username,
        'password': password,
      });

      final responseData = response is Response ? response.data : null;
      dynamic decodedResponse = responseData;
      if (responseData is String) {
        decodedResponse = jsonDecode(responseData);
      }
      final data = decodedResponse is Map
          ? Map<String, dynamic>.from(decodedResponse)
          : null;
      if (data == null) {
        errorToast('Invalid server response.');
        return;
      }
      final accessToken = data['access_token'] as String?;

      if (accessToken == null || accessToken.isEmpty) {
        errorToast('Invalid username or password.');
        return;
      }

      await _secureStore.storeSingleValue(
        SharedPrefsHelper.accessToken,
        accessToken,
      );
      await _secureStore.storeLoginDetails(data);
      successToast('Login successful.');
      Get.offAllNamed(Routes.dashboard);
    } catch (error) {
      if (error is DioException) {
        final responseData = error.response?.data;
        if (responseData is Map) {
          final message = responseData['message'];
          if (message is String && message.isNotEmpty) {
            errorToast(message);
          } else {
            errorToast('Unable to sign in. Please try again.');
          }
        } else if (responseData is String && responseData.isNotEmpty) {
          try {
            final decoded = jsonDecode(responseData);
            if (decoded is Map && decoded['message'] is String) {
              errorToast(decoded['message'] as String);
            } else {
              errorToast(responseData);
            }
          } catch (_) {
            errorToast(responseData);
          }
        } else {
          errorToast(error.message ?? 'Unable to sign in. Please try again.');
        }
      } else {
        errorToast('Unable to sign in. Please try again.');
      }
    } finally {
      isLoading.value = false;
    }
  }
}
