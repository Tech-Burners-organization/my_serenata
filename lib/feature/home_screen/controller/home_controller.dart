import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final userName = 'Music Lover'.obs;

  @override
  void onInit() {
    super.onInit();
    loadUserData();
  }

  void loadUserData() {
    // Fetch user data from storage or API
    // final storageService = Get.find<StorageService>();
    // final user = storageService.getUserData();
    // if (user != null) {
    //   userName.value = user.name;
    // }
  }

  void onBeginTap() {
    // Navigate to main home/dashboard screen
    Get.snackbar(
      'Welcome',
      'Let the music begin!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.white.withOpacity(0.9),
      colorText: Color(0xFF383A3C),
      duration: const Duration(seconds: 2),
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );

    // Navigate to next screen
    // Get.toNamed(AppRoutes.MAIN_HOME);
  }
}
