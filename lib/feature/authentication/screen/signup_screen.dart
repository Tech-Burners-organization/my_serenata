import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_serenata/feature/authentication/controller/signup_controller.dart';

// Main Sign Up Screen with Step Management
class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignUpController());

    return Scaffold(
      body: Obx(() {
        switch (controller.currentStep.value) {
          case 0:
            return EmailPhoneStep(controller: controller);
          case 1:
            return OTPVerificationStep(controller: controller);
          case 2:
            return SetPasswordStep(controller: controller);
          case 3:
            return FullNameStep(controller: controller);
          default:
            return EmailPhoneStep(controller: controller);
        }
      }),
    );
  }
}

// Step 1: Email or Phone Number
class EmailPhoneStep extends StatelessWidget {
  final SignUpController controller;

  const EmailPhoneStep({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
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
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 12),
                        Container(
                          height: 36,
                          width: 36,
                          decoration: BoxDecoration(
                            color: Color(0xFFFFFFE3),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xFFDE7107).withOpacity(0.8),
                                blurRadius: 12,
                                spreadRadius: 0,
                                offset: Offset(0, 0),
                              ),
                            ],
                          ),
                          child: IconButton(
                            icon: Icon(Icons.arrow_back_ios_new,
                              color: Color(0xFF383A3C),
                              size: 16,
                            ),
                            onPressed: () => Get.back(),
                            padding: EdgeInsets.zero,
                            constraints: BoxConstraints(),
                          ),
                        ),
                        const SizedBox(height: 28),
                        Text(
                          'Your email or phone number?',
                          style: GoogleFonts.ebGaramond(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF383A3C),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Enter your valid email address or phone number to receive a verification code',
                          style: GoogleFonts.ebGaramond(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF383A3C),
                          ),
                        ),
                        const SizedBox(height: 48),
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
                          controller: controller.emailPhoneController,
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
                        const Spacer(),
                        Obx(() => IgnorePointer(
                          ignoring: !controller.isNextButtonVisible.value || controller.isLoading.value,
                          child: AnimatedOpacity(
                            opacity: controller.isNextButtonVisible.value ? 1.0 : 0.3,
                            duration: Duration(milliseconds: 300),
                            child: SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: ElevatedButton(
                                onPressed: controller.onNextFromEmailPhone,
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
                                  'Next',
                                  style: GoogleFonts.ebGaramond(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w700,
                                    fontStyle: FontStyle.italic,
                                    color: Color(0xFF383A3C),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        )),
                        const SizedBox(height: 24),
                        Center(
                          child: Column(
                            children: [
                              Text(
                                "Have an account?",
                                style: GoogleFonts.ebGaramond(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFFFFFFE3),
                                ),
                              ),
                              TextButton(
                                onPressed: controller.onSignIn,
                                child: Text(
                                  'Sign In',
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
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// Step 2: OTP Verification
class OTPVerificationStep extends StatelessWidget {
  final SignUpController controller;

  const OTPVerificationStep({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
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
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 12),
                        Container(
                          height: 36,
                          width: 36,
                          decoration: BoxDecoration(
                            color: Color(0xFFFFFFE3),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xFFDE7107).withOpacity(0.8),
                                blurRadius: 12,
                                spreadRadius: 0,
                                offset: Offset(0, 0),
                              ),
                            ],
                          ),
                          child: IconButton(
                            icon: Icon(Icons.arrow_back_ios_new,
                              color: Color(0xFF383A3C),
                              size: 16,
                            ),
                            onPressed: () => Get.back(),
                            padding: EdgeInsets.zero,
                            constraints: BoxConstraints(),
                          ),
                        ),
                        const SizedBox(height: 28),
                        Text(
                          'Enter the code we sent to',
                          style: GoogleFonts.ebGaramond(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF383A3C),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          controller.emailPhoneController.text,
                          style: GoogleFonts.ebGaramond(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF383A3C),
                          ),
                        ),
                        const SizedBox(height: 48),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: List.generate(6, (index) {
                            return Obx(() {
                              final hasText = controller.otpControllers[index].text.isNotEmpty;
                              final isFocused = controller.otpFocusStates[index].value;

                              return Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  color: (hasText || isFocused) ? Color(0xFFFFFFE3) : Colors.transparent,
                                  borderRadius: BorderRadius.circular(12),
                                  border: (hasText || isFocused)
                                      ? null
                                      : Border.all(
                                    color: Color(0xFF4D4D4D),
                                    width: 1,
                                  ),
                                  boxShadow: isFocused  // শুধু focus থাকলে shadow
                                      ? [
                                    BoxShadow(
                                      color: Color(0xFFDE7107).withOpacity(0.8),
                                      blurRadius: 12,
                                      spreadRadius: 0,
                                      offset: Offset(0, 0),
                                    ),
                                  ]
                                      : null,
                                ),
                                child: TextField(
                                  controller: controller.otpControllers[index],
                                  focusNode: controller.otpFocusNodes[index],
                                  textAlign: TextAlign.center,
                                  keyboardType: TextInputType.number,
                                  maxLength: 1,
                                  style: GoogleFonts.ebGaramond(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF383A3C),
                                  ),
                                  decoration: InputDecoration(
                                    counterText: '',
                                    filled: false,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide.none,
                                    ),
                                    contentPadding: const EdgeInsets.symmetric(
                                      vertical: 10,
                                    ),
                                  ),
                                  onChanged: (value) {
                                    if (value.isNotEmpty && index < 5) {
                                      FocusScope.of(context).nextFocus();
                                    } else if (value.isEmpty && index > 0) {
                                      FocusScope.of(context).previousFocus();
                                    }
                                  },
                                ),
                              );
                            });
                          }),
                        ),
                        const SizedBox(height: 48),
                        Obx(() => Center(
                          child: RichText(
                            text: TextSpan(
                              style: GoogleFonts.ebGaramond(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF383A3C),
                              ),
                              children: [
                                TextSpan(text: "Didn't get OTP? "),
                                if (controller.resendTimer.value > 0)
                                  TextSpan(
                                    text: "Resend in ${controller.resendTimer.value} sec",
                                    style: TextStyle(fontWeight: FontWeight.w700),
                                  ),
                              ],
                            ),
                          ),
                        )),
                        if (controller.resendTimer.value == 0)
                          Center(
                            child: TextButton(
                              onPressed: controller.resendOTP,
                              child: Text(
                                'Resend',
                                style: GoogleFonts.ebGaramond(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF383A3C),
                                ),
                              ),
                            ),
                          ),
                        const Spacer(),
                        Obx(() => IgnorePointer(
                          ignoring: !controller.isOtpComplete.value || controller.isLoading.value,
                          child: AnimatedOpacity(
                            opacity: controller.isOtpComplete.value ? 1.0 : 0.3,
                            duration: Duration(milliseconds: 300),
                            child: SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: ElevatedButton(
                                onPressed: controller.onVerifyOTP,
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
                                  'Next',
                                  style: GoogleFonts.ebGaramond(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w700,
                                    fontStyle: FontStyle.italic,
                                    color: Color(0xFF383A3C),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        )),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// Step 3: Set Password
class SetPasswordStep extends StatelessWidget {
  final SignUpController controller;

  const SetPasswordStep({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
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
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 12),
                        Container(
                          height: 36,
                          width: 36,
                          decoration: BoxDecoration(
                            color: Color(0xFFFFFFE3),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xFFDE7107).withOpacity(0.8),
                                blurRadius: 12,
                                spreadRadius: 0,
                                offset: Offset(0, 0),
                              ),
                            ],
                          ),
                          child: IconButton(
                            icon: Icon(Icons.arrow_back_ios_new,
                              color: Color(0xFF383A3C),
                              size: 16,
                            ),
                            onPressed: () => Get.back(),
                            padding: EdgeInsets.zero,
                            constraints: BoxConstraints(),
                          ),
                        ),
                        const SizedBox(height: 28),
                        Text(
                          'Set password',
                          style: GoogleFonts.ebGaramond(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF383A3C),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Set a strong password to secure your account',
                          style: GoogleFonts.ebGaramond(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF383A3C),
                          ),
                        ),
                        const SizedBox(height: 48),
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
                              horizontal: 12,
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
                        const SizedBox(height: 24),
                        _buildPasswordRequirement(
                          controller.hasMinLength,
                          'At least 8 character',
                        ),
                        const SizedBox(height: 8),
                        _buildPasswordRequirement(
                          controller.hasSpecialChar,
                          'At least 1 special character',
                        ),
                        const SizedBox(height: 8),
                        _buildPasswordRequirement(
                          controller.hasUpperCase,
                          'At least 1 uppercase letter',
                        ),
                        const SizedBox(height: 8),
                        _buildPasswordRequirement(
                          controller.hasLowerCase,
                          'At least 1 lowercase letter',
                        ),
                        const SizedBox(height: 8),
                        _buildPasswordRequirement(
                          controller.hasNumber,
                          'At least 1 number',
                        ),
                        const Spacer(),
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: controller.onNextFromPassword,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFFFFFFE3),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(100),
                              ),
                              elevation: 0,
                            ),
                            child: Text(
                              'Next',
                              style: GoogleFonts.ebGaramond(
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                fontStyle: FontStyle.italic,
                                color: Color(0xFF383A3C),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildPasswordRequirement(RxBool condition, String text) {
    return Obx(() => Row(
      children: [
        Icon(
          condition.value
              ? Icons.check_circle_outline
              : Icons.radio_button_unchecked,
          size: 20,
          color: condition.value
              ? Color(0xFF383A3C)
              : Color(0xFF383A3C),
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: GoogleFonts.ebGaramond(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Color(0xFF383A3C),
          ),
        ),
      ],
    ));
  }
}

// Step 4: Full Name
class FullNameStep extends StatelessWidget {
  final SignUpController controller;

  const FullNameStep({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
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
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 12),
                        Container(
                          height: 36,
                          width: 36,
                          decoration: BoxDecoration(
                            color: Color(0xFFFFFFE3),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xFFDE7107).withOpacity(0.8),
                                blurRadius: 12,
                                spreadRadius: 0,
                                offset: Offset(0, 0),
                              ),
                            ],
                          ),
                          child: IconButton(
                            icon: Icon(Icons.arrow_back_ios_new,
                              color: Color(0xFF383A3C),
                              size: 16,
                            ),
                            onPressed: () => Get.back(),
                            padding: EdgeInsets.zero,
                            constraints: BoxConstraints(),
                          ),
                        ),
                        const SizedBox(height: 28),
                        Text(
                          "What's your full name?",
                          style: GoogleFonts.ebGaramond(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF383A3C),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Enter your full name to complete the your new account creation',
                          style: GoogleFonts.ebGaramond(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF383A3C),
                          ),
                        ),
                        const SizedBox(height: 48),
                        Text(
                          'Full Name',
                          style: GoogleFonts.ebGaramond(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF383A3C),
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: controller.fullNameController,
                          decoration: InputDecoration(
                            hintText: 'Enter your full name',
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
                        const Spacer(),
                        Obx(() => IgnorePointer(
                          ignoring: !controller.isCompleteButtonVisible.value || controller.isLoading.value,
                          child: AnimatedOpacity(
                            opacity: controller.isCompleteButtonVisible.value ? 1.0 : 0.3,
                            duration: Duration(milliseconds: 300),
                            child: SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: ElevatedButton(
                                onPressed: controller.onCompleteSignUp,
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
                                  'Complete Sign Up',
                                  style: GoogleFonts.ebGaramond(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w700,
                                    fontStyle: FontStyle.italic,
                                    color: Color(0xFF383A3C),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        )),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}