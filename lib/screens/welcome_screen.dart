import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1A1040), AppTheme.bgDark],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(
              children: [
                const Spacer(),
                _buildLogo().animate().fadeIn(duration: 600.ms).slideY(begin: -0.3),
                const SizedBox(height: 32),
                _buildTitle().animate().fadeIn(delay: 200.ms, duration: 600.ms),
                const SizedBox(height: 16),
                _buildSubtitle().animate().fadeIn(delay: 400.ms, duration: 600.ms),
                const SizedBox(height: 48),
                _buildIllustration().animate().fadeIn(delay: 300.ms, duration: 800.ms).scale(begin: const Offset(0.8, 0.8)),
                const Spacer(),
                _buildButtons(context).animate().fadeIn(delay: 600.ms, duration: 600.ms).slideY(begin: 0.3),
                const SizedBox(height: 16),
                _buildTerms().animate().fadeIn(delay: 800.ms),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 48, height: 48,
          decoration: BoxDecoration(
            color: AppTheme.primary,
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(Icons.description_rounded, color: Colors.white, size: 26),
        ),
        const SizedBox(width: 12),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(text: 'CV', style: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.w800, color: Colors.white)),
              TextSpan(text: 'Pro ', style: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.w800, color: AppTheme.accent)),
              TextSpan(text: 'AI', style: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.w800, color: Colors.white)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTitle() {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        children: [
          TextSpan(text: 'Welcome to\n', style: GoogleFonts.poppins(fontSize: 32, fontWeight: FontWeight.w700, color: Colors.white)),
          TextSpan(text: 'CVPro AI', style: GoogleFonts.poppins(fontSize: 32, fontWeight: FontWeight.w700, color: AppTheme.accent)),
        ],
      ),
    );
  }

  Widget _buildSubtitle() {
    return Text(
      'Build a professional CV in minutes\nwith the power of AI.',
      textAlign: TextAlign.center,
      style: GoogleFonts.poppins(fontSize: 15, color: AppTheme.textGrey, height: 1.6),
    );
  }

  Widget _buildIllustration() {
    return Container(
      width: 220, height: 220,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [AppTheme.primary.withOpacity(0.3), Colors.transparent],
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 160, height: 200,
            decoration: BoxDecoration(
              color: AppTheme.bgCard,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.border),
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Container(width: 32, height: 32, decoration: BoxDecoration(color: AppTheme.primary, shape: BoxShape.circle)),
                  const SizedBox(width: 8),
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Container(width: 70, height: 7, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4))),
                    const SizedBox(height: 4),
                    Container(width: 50, height: 5, decoration: BoxDecoration(color: AppTheme.textMuted, borderRadius: BorderRadius.circular(4))),
                  ]),
                ]),
                const SizedBox(height: 12),
                ...List.generate(5, (i) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Container(
                    width: double.infinity,
                    height: 5,
                    decoration: BoxDecoration(
                      color: i == 0 ? AppTheme.primary.withOpacity(0.6) : AppTheme.border,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                )),
              ],
            ),
          ),
          Positioned(
            bottom: 10, right: 10,
            child: Container(
              width: 44, height: 44,
              decoration: BoxDecoration(color: AppTheme.primary, shape: BoxShape.circle),
              child: const Center(child: Text('AI', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 14))),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButtons(BuildContext context) {
    return Column(children: [
      ElevatedButton(
        onPressed: () => Navigator.pushNamed(context, '/step1'),
        child: const Text('Get Started'),
      ),
      const SizedBox(height: 14),
      OutlinedButton(
        onPressed: () {},
        child: const Text('Login'),
      ),
    ]);
  }

  Widget _buildTerms() {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.textMuted),
        children: const [
          TextSpan(text: 'By continuing, you agree to our\n'),
          TextSpan(text: 'Terms of Service', style: TextStyle(color: AppTheme.accent)),
          TextSpan(text: ' and '),
          TextSpan(text: 'Privacy Policy', style: TextStyle(color: AppTheme.accent)),
        ],
      ),
    );
  }
}
