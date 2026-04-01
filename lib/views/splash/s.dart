import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'dart:async';

import '../auth/auth.dart';

// --- Theme Constants ---
const Color kPrimaryGreen = Color(0xFF22C55E);
const Color kTextDark = Color(0xFF1E293B);
const Color kTextGrey = Color(0xFF64748B);
const Color kCardWhite = Colors.white;

// ============================================================================
// SCREEN 1: NUTRITION SPLASH SCREEN
// ============================================================================

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(milliseconds: 3500), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // No background color specified to inherit from the app's theme
      body: Stack(
        children:[
          // Background Aesthetic Blobs (Abstract shapes for a healthy vibe)
          Positioned(
            top: -100,
            right: -50,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: kPrimaryGreen.withValues(alpha: 0.08),
              ),
            ),
          ),
          Positioned(
            bottom: -50,
            left: -80,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.orangeAccent.withValues(alpha: 0.08),
              ),
            ),
          ),

          // Main Content
          Padding(
            padding: const EdgeInsets.all(14.0),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children:[
                  // Icon Container (Leaf Icon for Nutrition)
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 7),
                    padding: const EdgeInsets.all(35),
                    decoration: BoxDecoration(
                      color: kCardWhite,
                      shape: BoxShape.circle,
                      boxShadow:[
                        BoxShadow(
                          color: kPrimaryGreen.withValues(alpha: 0.2),
                          blurRadius: 30,
                          offset: const Offset(0, 15),
                        ),
                      ],
                    ),
                    child: const FaIcon(
                      FontAwesomeIcons.leaf,
                      color: kPrimaryGreen,
                      size: 70,
                    ),
                  )
                      .animate()
                      .scale(duration: 900.ms, curve: Curves.elasticOut)
                      .then(delay: 100.ms)
                      .shimmer(duration: 1500.ms, color: kPrimaryGreen.withValues(alpha: 0.3)),

                  const SizedBox(height: 48),

                  // App Title
                  const Text(
                    "NUTRITRACK",
                    style: TextStyle(
                      color: kTextDark,
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2, end: 0),

                  const SizedBox(height: 12),

                  // Subtitle
                  const Text(
                    "Track your nutrition, day by day.",
                    style: TextStyle(
                      color: kTextGrey,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ).animate().fadeIn(delay: 700.ms),

                  const SizedBox(height: 80),

                  // Loading Indicator
                  SizedBox(
                    width: 44,
                    height: 44,
                    child: CircularProgressIndicator(
                      color: kPrimaryGreen,
                      strokeWidth: 4,
                      backgroundColor: kPrimaryGreen.withValues(alpha: 0.1),
                      strokeCap: StrokeCap.round,
                    ),
                  ).animate().fadeIn(delay: 1200.ms),
                ],
              ),
            ),
          ),

          // Version Footer
          Positioned(
            bottom: 50,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                "HEALTH & BALANCE • V1.0",
                style: TextStyle(
                  color: kTextGrey.withValues(alpha: 0.6),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
            ).animate().fadeIn(delay: 1400.ms),
          ),
        ],
      ),
    );
  }
}

