import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_serenata/config/imagesUrl.dart';
import 'package:my_serenata/feature/home_screen/controller/home_controller.dart';
import 'package:my_serenata/feature/menu/serenata_drawer.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: SerenataDrawer(),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFFDE8),
              Color(0xFFFFF4D4),
              Color(0xFFFFE8C0),
              Color(0xFFFFD4A8),
              Color(0xFFFFC090),
              Color(0xFFFF9F67),
            ],
            stops: [0.0, 0.2, 0.4, 0.6, 0.8, 1.0],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                const SizedBox(height: 24),

                // Logo
                Image.asset(
                  ImagesLink.splashLogo,
                  height: 92,
                  width: 134,
                ),

                const SizedBox(height: 12),

                // Tagline Text
                Text(
                  'Every tone begins with a\nfeeling',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.ebGaramond(
                    fontSize: 32,
                    fontWeight: FontWeight.w500,
                    fontStyle: FontStyle.italic,
                    color: Color(0xFF383A3C),
                    height: 1.3,
                  ),
                ),

                const Spacer(),

                // Centered Circle with Gradient
                Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Color(0xFFFFE8C0),
                        Color(0xFFFFD4A8),
                        Color(0xFFFFC090),
                        Color(0xFFFF9F67),
                      ],
                      stops: [0.0, 0.3, 0.6, 1.0],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0xFFFF9F67).withOpacity(0.4),
                        blurRadius: 40,
                        spreadRadius: 10,
                      ),
                    ],
                  ),
                ),

                const Spacer(),

                // Begin Button
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: controller.onBeginTap,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFFFFFE3),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      'Begin',
                      style: GoogleFonts.ebGaramond(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        fontStyle: FontStyle.italic,
                        color: Color(0xFF383A3C),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 48),
              ],
            ),
          ),
        ),
      ),
    );
  }
}