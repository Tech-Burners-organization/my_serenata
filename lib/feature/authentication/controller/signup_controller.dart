import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_serenata/routes/app_routes.dart';

class SignUpController extends GetxController {
  // Controllers for different steps
  final emailPhoneController = TextEditingController();
  final otpControllers = List.generate(6, (_) => TextEditingController());
  final otpFocusNodes = List.generate(6, (_) => FocusNode());
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final fullNameController = TextEditingController();

  // Observable states
  final currentStep = 0.obs;
  final isLoading = false.obs;
  final isPasswordVisible = false.obs;
  final isConfirmPasswordVisible = false.obs;
  final resendTimer = 29.obs;
  final isNextButtonVisible = false.obs;
  final isCompleteButtonVisible = false.obs;
  final isOtpComplete = false.obs; // NEW: OTP completion state
  final otpFocusStates = List.generate(6, (_) => false.obs);

  // Password requirements
  final hasMinLength = false.obs;
  final hasSpecialChar = false.obs;
  final hasUpperCase = false.obs;
  final hasLowerCase = false.obs;
  final hasNumber = false.obs;

  @override
  void onInit() {
    super.onInit();
    passwordController.addListener(_validatePassword);
    emailPhoneController.addListener(_checkEmailPhone);
    fullNameController.addListener(_checkFullName);

    // Add focus listeners for OTP fields
    for (int i = 0; i < otpFocusNodes.length; i++) {
      otpFocusNodes[i].addListener(() {
        otpFocusStates[i].value = otpFocusNodes[i].hasFocus;
      });

      // NEW: Add text change listeners for OTP fields
      otpControllers[i].addListener(_checkOtpComplete);
    }
  }

  void _checkEmailPhone() {
    isNextButtonVisible.value = emailPhoneController.text.isNotEmpty;
  }

  void _checkFullName() {
    isCompleteButtonVisible.value = fullNameController.text.trim().isNotEmpty;
  }

  // NEW: Check if all OTP fields are filled
  void _checkOtpComplete() {
    final otp = otpControllers.map((c) => c.text).join();
    isOtpComplete.value = otp.length == 6;
  }

  void _validatePassword() {
    final password = passwordController.text;
    hasMinLength.value = password.length >= 8;
    hasSpecialChar.value = password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
    hasUpperCase.value = password.contains(RegExp(r'[A-Z]'));
    hasLowerCase.value = password.contains(RegExp(r'[a-z]'));
    hasNumber.value = password.contains(RegExp(r'[0-9]'));
  }

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
  }

  bool isOtpFieldActive(int index) {
    return otpControllers[index].text.isNotEmpty || otpFocusNodes[index].hasFocus;
  }

  void onNextFromEmailPhone() {
    if (emailPhoneController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter email or phone number',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
      );
      return;
    }

    isLoading.value = true;
    Future.delayed(const Duration(seconds: 1), () {
      isLoading.value = false;
      currentStep.value = 1;
      startResendTimer();
    });
  }

  void onVerifyOTP() {
    final otp = otpControllers.map((c) => c.text).join();
    if (otp.length != 6) {
      Get.snackbar(
        'Error',
        'Please enter complete OTP',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
      );
      return;
    }

    isLoading.value = true;
    Future.delayed(const Duration(seconds: 1), () {
      isLoading.value = false;
      currentStep.value = 2;
    });
  }

  void resendOTP() {
    if (resendTimer.value == 0) {
      Get.snackbar(
        'Success',
        'OTP resent successfully',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.shade100,
      );
      startResendTimer();
    }
  }

  void startResendTimer() {
    resendTimer.value = 29;
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (resendTimer.value > 0) {
        resendTimer.value--;
        return true;
      }
      return false;
    });
  }

  void onNextFromPassword() {
    if (passwordController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter password',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
      );
      return;
    }

    if (!hasMinLength.value || !hasSpecialChar.value ||
        !hasUpperCase.value || !hasLowerCase.value || !hasNumber.value) {
      Get.snackbar(
        'Error',
        'Please meet all password requirements',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
      );
      return;
    }

    currentStep.value = 3;
  }

  void onCompleteSignUp() {
    if (fullNameController.text.trim().isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter your full name',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
      );
      return;
    }

    isLoading.value = true;
    Future.delayed(const Duration(seconds: 2), () {
      isLoading.value = false;
      Get.snackbar(
        'Success',
        'Account created successfully',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.shade100,
      );

      Get.toNamed(AppRoutes.SIGNINSCREEN);
    });
  }

  void onSignIn() {
    Get.back();
  }

  @override
  void onClose() {
    emailPhoneController.dispose();
    for (var controller in otpControllers) {
      controller.dispose();
    }
    for (var focusNode in otpFocusNodes) {
      focusNode.dispose();
    }
    passwordController.dispose();
    confirmPasswordController.dispose();
    fullNameController.dispose();
    super.onClose();
  }
}