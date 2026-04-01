import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:healthnutritionapp/views/home/home.dart';


const Color kPrimaryGreen = Color(0xFF22C55E); // Vibrant Fresh Green
const Color kTextDark = Color(0xFF1E293B);     // Deep Slate for Headings
const Color kTextGrey = Color(0xFF64748B);     // Slate Gray for Subtitles
const Color kCardWhite = Colors.white;         // Clean White

// Additional UI colors to complement the splash theme
const Color kBackground = Color(0xFFF8FAFC);   // Very light slate for app background
const Color kInputBg = Color(0xFFF1F5F9);      // Slightly darker slate for inputs



/// Reusable Background Blobs to match the Splash Screen's aesthetic perfectly.
class BackgroundBlobs extends StatelessWidget {
  const BackgroundBlobs({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children:[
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
      ],
    );
  }
}

class PillTextField extends StatelessWidget {
  final String hint;
  final IconData icon;
  final bool obscure;

  const PillTextField({
    super.key,
    required this.hint,
    required this.icon,
    this.obscure = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: kTextGrey.withValues(alpha: 0.1)),
        boxShadow:[
          BoxShadow(
            color: kTextDark.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        obscureText: obscure,
        style: GoogleFonts.poppins(color: kTextDark, fontWeight: FontWeight.w500),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.poppins(color: kTextGrey.withValues(alpha: 0.7), fontSize: 14),
          prefixIcon: Padding(
            padding: const EdgeInsets.only(left: 20, right: 12),
            child: Icon(icon, size: 20, color: kPrimaryGreen),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        ),
      ),
    );
  }
}

class PillButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const PillButton({super.key, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 60,
        decoration: BoxDecoration(
          color: kPrimaryGreen,
          borderRadius: BorderRadius.circular(50),
          boxShadow:[
            BoxShadow(
              color: kPrimaryGreen.withValues(alpha: 0.3),
              blurRadius: 20,
              offset: const Offset(0, 8),
            )
          ],
        ),
        child: Center(
          child: Text(
            label,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.0,
            ),
          ),
        ),
      ).animate().scale(delay: 100.ms, curve: Curves.easeOutBack),
    );
  }
}

// =============================================================================
// SCREEN 1: LOGIN SCREEN
// =============================================================================

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: const BackButton(color: kTextDark)
      ),
      body: Stack(
        children:[
          const BackgroundBlobs(), // Reusable splash background
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children:[
                  const SizedBox(height: 20),

                  // Matching the leaf container from Splash Screen
                  Container(
                    padding: const EdgeInsets.all(24),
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
                    child: const FaIcon(FontAwesomeIcons.leaf, color: kPrimaryGreen, size: 40),
                  ).animate().scale(duration: 600.ms, curve: Curves.easeOutBack),

                  const SizedBox(height: 32),
                  Text(
                    "Welcome Back",
                    style: GoogleFonts.poppins(fontSize: 32, color: kTextDark, fontWeight: FontWeight.bold),
                  ).animate().fadeIn().slideY(begin: -0.2),

                  const SizedBox(height: 8),
                  Text(
                    "Log in to track your nutrition.",
                    style: GoogleFonts.poppins(color: kTextGrey, fontSize: 15),
                    textAlign: TextAlign.center,
                  ).animate().fadeIn(delay: 200.ms),

                  const SizedBox(height: 48),

                  const PillTextField(hint: "Email Address", icon: FontAwesomeIcons.solidEnvelope),
                  const SizedBox(height: 16),
                  const PillTextField(hint: "Password", icon: FontAwesomeIcons.lock, obscure: true),

                  Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 8, bottom: 24),
                      child: TextButton(
                        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ForgotPasswordScreen())),
                        child: Text(
                            "Forgot Password?",
                            style: GoogleFonts.poppins(color: kTextGrey, fontWeight: FontWeight.w600, fontSize: 13)
                        ),
                      ),
                    ),
                  ),

                  PillButton(
                    label: "SIGN IN",
                    onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen())),
                  ).animate().slideY(begin: 0.2, duration: 600.ms),

                  const SizedBox(height: 32),
                  TextButton(
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SignupScreen())),
                    child: RichText(
                      text: TextSpan(
                        style: GoogleFonts.poppins(color: kTextGrey),
                        children:[
                          const TextSpan(text: "Don't have an account? "),
                          TextSpan(text: "Sign Up", style: GoogleFonts.poppins(color: kPrimaryGreen, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// SCREEN 2: SIGNUP SCREEN
// =============================================================================

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: const BackButton(color: kTextDark)
      ),
      body: Stack(
        children:[
          const BackgroundBlobs(),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children:[
                  const SizedBox(height: 10),
                  Text(
                    "Fresh Start",
                    style: GoogleFonts.poppins(fontSize: 32, color: kTextDark, fontWeight: FontWeight.bold),
                  ).animate().fadeIn().slideY(begin: -0.2),

                  const SizedBox(height: 8),
                  Text(
                    "Create your healthy profile today.",
                    style: GoogleFonts.poppins(color: kTextGrey, fontSize: 15),
                    textAlign: TextAlign.center,
                  ).animate().fadeIn(delay: 200.ms),

                  const SizedBox(height: 48),

                  const PillTextField(hint: "Full Name", icon: FontAwesomeIcons.user),
                  const SizedBox(height: 16),
                  const PillTextField(hint: "Email Address", icon: FontAwesomeIcons.solidEnvelope),
                  const SizedBox(height: 16),
                  const PillTextField(hint: "Password", icon: FontAwesomeIcons.lock, obscure: true),

                  const SizedBox(height: 40),

                  PillButton(
                    label: "CREATE ACCOUNT",
                    onTap: () => Navigator.pop(context),
                  ).animate().slideY(begin: 0.2, duration: 600.ms),

                  const SizedBox(height: 32),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: RichText(
                      text: TextSpan(
                        style: GoogleFonts.poppins(color: kTextGrey),
                        children:[
                          const TextSpan(text: "Already tracking? "),
                          TextSpan(text: "Sign In", style: GoogleFonts.poppins(color: kPrimaryGreen, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// SCREEN 3: FORGOT PASSWORD SCREEN
// =============================================================================

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: const BackButton(color: kTextDark)
      ),
      body: Stack(
        children:[
          const BackgroundBlobs(),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children:[
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(24),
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
                    child: const FaIcon(FontAwesomeIcons.key, color: kPrimaryGreen, size: 32),
                  ).animate().scale(duration: 600.ms),

                  const SizedBox(height: 32),
                  Text(
                    "Recover Account",
                    style: GoogleFonts.poppins(fontSize: 32, color: kTextDark, fontWeight: FontWeight.bold),
                  ).animate().fadeIn().slideY(begin: -0.2),

                  const SizedBox(height: 8),
                  Text(
                    "Enter your email to get a reset link.",
                    style: GoogleFonts.poppins(color: kTextGrey, fontSize: 15),
                    textAlign: TextAlign.center,
                  ).animate().fadeIn(delay: 200.ms),

                  const SizedBox(height: 48),

                  const PillTextField(hint: "Email Address", icon: FontAwesomeIcons.solidEnvelope),

                  const SizedBox(height: 40),

                  PillButton(
                    label: "SEND INSTRUCTIONS",
                    onTap: () => Navigator.pop(context),
                  ).animate().slideY(begin: 0.2, duration: 600.ms),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}