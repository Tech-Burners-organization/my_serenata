import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_serenata/routes/app_routes.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final isPasswordVisible = false.obs;
  final rememberMe = false.obs;
  final isLoading = false.obs;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleRememberMe(bool? value) {
    rememberMe.value = value ?? false;
  }

  Future<void> onSignIn() async {
    // Validation
    if (emailController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter email or phone number',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.9),
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }

    if (passwordController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter password',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.9),
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }

    try {
      isLoading.value = true;

      // Your API call here
      // Example:
      // final response = await AuthService().login(
      //   email: emailController.text.trim(),
      //   password: passwordController.text,
      //   rememberMe: rememberMe.value,
      // );

      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // If login successful
      Get.snackbar(
        'Success',
        'Welcome back!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.withOpacity(0.9),
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
        icon: Icon(Icons.check_circle, color: Colors.white),
      );

      // Save remember me preference if needed
      if (rememberMe.value) {
        // Save to local storage
        // await StorageService().saveCredentials(emailController.text);
      }

      // Clear password for security
      passwordController.clear();

      // Navigate to home screen and remove all previous routes
      await Future.delayed(const Duration(milliseconds: 500));
      Get.offAllNamed(AppRoutes.HOME);

    } catch (e) {
      // Handle error
      Get.snackbar(
        'Login Failed',
        e.toString().contains('Exception:')
            ? e.toString().replaceAll('Exception:', '').trim()
            : 'Invalid credentials. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.9),
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
        icon: Icon(Icons.error_outline, color: Colors.white),
      );
    } finally {
      isLoading.value = false;
    }
  }

  void onForgotPassword() {
    //Get.toNamed(AppRoutes.FORGOT_PASSWORD);
  }

  void onSignUp() {
    Get.toNamed(AppRoutes.SIGNUPSCREEN);
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
