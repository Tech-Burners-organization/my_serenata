import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:my_serenata/config/imagesUrl.dart';
import 'package:my_serenata/routes/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  final storage = GetStorage();
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );

    // Logo animation 1 second পরে শুরু হবে
    Future.delayed(const Duration(seconds: 1), () {
      _animationController.forward();
    });

    // Total 3 seconds পরে navigate করবে (1s delay + 2s display)
    Future.delayed(const Duration(seconds: 3), () {
      final token = storage.read('token');
      if (token != null) {
        Get.offAllNamed(AppRoutes.SIGNINSCREEN);
      } else {
        Get.offAllNamed(AppRoutes.SIGNINSCREEN);
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFFDE8), // Ivory/Light cream at top
              Color(0xFFFFF4D4), // Lighter peach
              Color(0xFFFFE8C0), // Light orange-peach
              Color(0xFFFFD4A8), // Medium peach
              Color(0xFFFFC090), // Orange-peach
              Color(0xFFFF9F67), // Deep orange
            ],
            stops: [0.0, 0.2, 0.4, 0.6, 0.8, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // Background blur layer (optional - can adjust or remove if not needed)
            Center(
              child: Container(
                width: 440,
                height: 180,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(600),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xFFFFB380).withOpacity(0.3),
                      blurRadius: 200,
                      spreadRadius: 0,
                    ),
                  ],
                ),
              ),
            ),
            // Logo with fade animation
            Center(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Image.asset(
                  ImagesLink.splashLogo,
                  height: 200,
                  width: 293,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}