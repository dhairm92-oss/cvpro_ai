import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../providers/cv_provider.dart';

class PaywallScreen extends StatefulWidget {
  const PaywallScreen({super.key});
  @override
  State<PaywallScreen> createState() => _PaywallState();
}

class _PaywallState extends State<PaywallScreen> {
  bool _isMonthly = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new_rounded), onPressed: () => Navigator.pop(context)),
        title: const Text('Upgrade to Premium'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(children: [
          const SizedBox(height: 24),
          const Icon(Icons.workspace_premium_rounded, color: Color(0xFFFFD700), size: 56)
            .animate().scale(duration: 600.ms, curve: Curves.elasticOut),
          const SizedBox(height: 16),
          Text('Unlock Unlimited Features',
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w700, color: AppTheme.textWhite)),
          const SizedBox(height: 8),
          Text('Take your job search to the next level.',
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(fontSize: 14, color: AppTheme.textGrey)),
          const SizedBox(height: 32),
          _buildPlanCard(
            isSelected: !_isMonthly,
            badge: 'Most Popular',
            title: 'One-time Pack',
            price: '\$9.99',
            period: '',
            features: ['1 Enhanced CV', 'Cover Letter', 'Interview Tips', 'ATS Optimization'],
            onTap: () => setState(() => _isMonthly = false),
          ).animate().fadeIn(delay: 200.ms).slideX(begin: -0.2),
          const SizedBox(height: 16),
          _buildPlanCard(
            isSelected: _isMonthly,
            badge: null,
            title: 'Premium Monthly',
            price: '\$19.99',
            period: '/ month',
            features: ['Unlimited CVs', 'Cover Letters', 'Interview Tips', 'Priority Support'],
            onTap: () => setState(() => _isMonthly = true),
          ).animate().fadeIn(delay: 350.ms).slideX(begin: 0.2),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () {
              context.read<CVProvider>().setPremium(true);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Premium activated! (Demo mode)',
                  style: GoogleFonts.poppins()), backgroundColor: AppTheme.success));
              Navigator.pop(context);
            },
            child: Text('Continue to Payment', style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 16)),
          ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.3),
          const SizedBox(height: 16),
          Text('Cancel anytime • Secure payment', style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.textMuted)),
          const SizedBox(height: 32),
        ]),
      ),
    );
  }

  Widget _buildPlanCard({
    required bool isSelected,
    String? badge,
    required String title,
    required String price,
    required String period,
    required List<String> features,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppTheme.bgCard,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected ? AppTheme.primary : AppTheme.border,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected ? [BoxShadow(color: AppTheme.primary.withOpacity(0.2), blurRadius: 16, offset: const Offset(0, 4))] : [],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            if (badge != null) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: AppTheme.primary, borderRadius: BorderRadius.circular(20)),
                child: Text(badge, style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.white)),
              ),
              const Spacer(),
            ] else
              const Spacer(),
            Radio<bool>(value: !_isMonthly == isSelected || (_isMonthly && isSelected),
              groupValue: true, onChanged: (_) => onTap(),
              activeColor: AppTheme.primary),
          ]),
          const SizedBox(height: 8),
          Text(title, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: AppTheme.textWhite)),
          const SizedBox(height: 4),
          Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(price, style: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.w800, color: AppTheme.textWhite)),
            if (period.isNotEmpty) ...[
              const SizedBox(width: 4),
              Padding(padding: const EdgeInsets.only(bottom: 4),
                child: Text(period, style: GoogleFonts.poppins(fontSize: 14, color: AppTheme.textGrey))),
            ],
          ]),
          const SizedBox(height: 16),
          ...features.map((f) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(children: [
              const Icon(Icons.check_circle_rounded, size: 18, color: AppTheme.success),
              const SizedBox(width: 10),
              Text(f, style: GoogleFonts.poppins(fontSize: 14, color: AppTheme.textWhite)),
            ]),
          )),
        ]),
      ),
    );
  }
}
