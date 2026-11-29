import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_serenata/config/imagesUrl.dart';
import 'package:my_serenata/feature/authentication/controller/sign_in_controller.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());

    return Scaffold(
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
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 55),

                // Logo
                Image.asset(
                  ImagesLink.splashLogo,
                  height: 122,
                  width: 178,
                ),

                const SizedBox(height: 24),

                // Welcome Text
                Text(
                  'Welcome to My Serenata',
                  style: GoogleFonts.ebGaramond(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF383A3C),
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  'Please enter email or phone number and password',
                  style: GoogleFonts.ebGaramond(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF383A3C),
                  ),
                ),

                const SizedBox(height: 48),

                // Email or Phone Number Field
                Text(
                  'Email or Phone Number',
                  style: GoogleFonts.ebGaramond(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF383A3C),
                  ),
                ),

                const SizedBox(height: 8),

                TextField(
                  controller: controller.emailController,
                  decoration: InputDecoration(
                    hintText: 'Enter email or phone number',
                    hintStyle: GoogleFonts.ebGaramond(
                      color: Color(0xFF777777),
                      fontSize: 16,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // Password Field
                Text(
                  'Password',
                  style: GoogleFonts.ebGaramond(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF383A3C),
                  ),
                ),

                const SizedBox(height: 8),

                Obx(() => TextField(
                  controller: controller.passwordController,
                  obscureText: !controller.isPasswordVisible.value,
                  decoration: InputDecoration(
                    hintText: 'Enter password',
                    hintStyle: GoogleFonts.ebGaramond(
                      color: Color(0xFF777777),
                      fontSize: 16,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        controller.isPasswordVisible.value
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: Color(0xFF777777),
                      ),
                      onPressed: controller.togglePasswordVisibility,
                    ),
                  ),
                )),

                const SizedBox(height: 12),

                // Remember Me & Forgot Password
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Transform.scale(
                            scale: 0.9,
                            child: Obx(() => Checkbox(
                              value: controller.rememberMe.value,
                              onChanged: controller.toggleRememberMe,
                              activeColor: Color(0xFF3F1C00),
                              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              visualDensity: VisualDensity(horizontal: -4, vertical: -4),
                            )),
                          ),
                          Text(
                            'Remember Me',
                            style: GoogleFonts.ebGaramond(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF383A3C),
                            ),
                          ),
                        ],
                      ),
                      TextButton(
                        onPressed: controller.onForgotPassword,
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: Size(0, 0),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text(
                          'Forgot Password?',
                          style: GoogleFonts.ebGaramond(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF383A3C),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Sign In Button
                Obx(() => SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: controller.isLoading.value
                        ? null
                        : controller.onSignIn,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFFFFFE3),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100),
                      ),
                      elevation: 0,
                    ),
                    child: controller.isLoading.value
                        ? SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Color(0xFF2D1B3D),
                        ),
                      ),
                    )
                        : Text(
                      'Sign In',
                      style: GoogleFonts.ebGaramond(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        fontStyle: FontStyle.italic,
                        color: Color(0xFF383A3C),
                      ),
                    ),
                  ),
                )),

                const SizedBox(height: 75),

                // Sign Up Link
                Center(
                  child: Column(
                    children: [
                      Text(
                        "Don't have any account?",
                        style: GoogleFonts.ebGaramond(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFFFFFFE3),
                        ),
                      ),
                      TextButton(
                        onPressed: controller.onSignUp,
                        child: Text(
                          'Sign Up',
                          style: GoogleFonts.ebGaramond(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFFFFFFE3),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}