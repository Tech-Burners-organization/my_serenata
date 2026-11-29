import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_serenata/config/imagesUrl.dart';

class SerenataDrawer extends StatelessWidget {
  const SerenataDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFFFFDE8).withOpacity(0.90),
            Color(0xFFFFF4D4).withOpacity(0.90),
            Color(0xFFFFE8C0).withOpacity(0.90),
            Color(0xFFFFD4A8).withOpacity(0.90),
            Color(0xFFFFC090).withOpacity(0.90),
            Color(0xFFFF9F67).withOpacity(0.90),
          ],
          stops: [0.0, 0.2, 0.4, 0.6, 0.8, 1.0],
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Profile Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
              child: Row(
                children: [
                  // Profile Avatar
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFF383A3C),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0xFF383A3C).withOpacity(0.2),
                          blurRadius: 12,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  // User Name
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Cole Harrison',
                        style: GoogleFonts.ebGaramond(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF383A3C),
                        ),
                      ),
                      //const SizedBox(height: 4),
                      // User Email
                      Text(
                        'cole.harrison563@gmail.com',
                        style: GoogleFonts.ebGaramond(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF383A3C).withOpacity(0.7),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // Menu Items
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _DrawerMenuItem(
                    icon: ImagesLink.wheelIcon,
                    title: 'Mood Wheel',
                    onTap: () {
                      // Navigate to Mood Wheel
                    },
                  ),
                  _DrawerMenuItem(
                    icon: ImagesLink.whisperIcon,
                    title: 'Word or Whisper',
                    onTap: () {
                      // Navigate to Word or Whisper
                    },
                  ),
                  _DrawerMenuItem(
                    icon: ImagesLink.echoIcon,
                    title: 'Echo of Emotion',
                    onTap: () {
                      // Navigate to Echo of Emotion
                    },
                  ),
                  _DrawerMenuItem(
                    icon: ImagesLink.harmonicIcon,
                    title: 'Harmonic History',
                    onTap: () {
                      // Navigate to Harmonic History
                    },
                  ),
                  _DrawerMenuItem(
                    icon: ImagesLink.reflectionIcon,
                    title: 'Guided Reflection',
                    onTap: () {
                      // Navigate to Guided Reflection
                    },
                  ),
                  _DrawerMenuItem(
                    icon: ImagesLink.drivingIcon,
                    title: 'Calm Driving',
                    onTap: () {
                      // Navigate to Calm Driving
                    },
                  ),
                ],
              ),
            ),

            // Log Out Button
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: InkWell(
                onTap: () {
                  // Handle logout
                },
                borderRadius: BorderRadius.circular(100),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 12,
                  ),
                  decoration: BoxDecoration(
                    color: Color(0xFFFFEFEF),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0xFF383A3C).withOpacity(0.1),
                        blurRadius: 8,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.logout_outlined,
                        size: 20,
                        color: Color(0xFFF50004),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Log Out',
                        style: GoogleFonts.ebGaramond(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFFF50004),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerMenuItem extends StatelessWidget {
  final String icon;
  final String title;
  final VoidCallback onTap;

  const _DrawerMenuItem({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              SvgPicture.asset(
                icon,
              ),
              const SizedBox(width: 16),
              Text(
                title,
                style: GoogleFonts.ebGaramond(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF383A3C),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}