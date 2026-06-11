import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../providers/cv_provider.dart';
import '../services/ai_service.dart';

class AIEnhanceScreen extends StatefulWidget {
  const AIEnhanceScreen({super.key});
  @override
  State<AIEnhanceScreen> createState() => _AIEnhanceState();
}

class _AIEnhanceState extends State<AIEnhanceScreen> {
  final List<String> _steps = [
    'Analyzing your information',
    'Improving content quality',
    'Optimizing for ATS',
    'Generating professional layout',
  ];
  int _currentStep = 0;
  bool _done = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _startEnhancement();
  }

  Future<void> _startEnhancement() async {
    final provider = context.read<CVProvider>();
    for (int i = 0; i < _steps.length; i++) {
      await Future.delayed(const Duration(milliseconds: 900));
      if (mounted) setState(() => _currentStep = i + 1);
    }
    try {
      final result = await AIService.enhanceCV(provider.cv);
      provider.setEnhancedContent(
        summary: result['summary'],
        coverLetter: result['cover_letter'],
        tips: result['tips'],
      );
      if (mounted) setState(() => _done = true);
      await Future.delayed(const Duration(milliseconds: 600));
      if (mounted) Navigator.pushNamed(context, '/cv_preview');
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter, end: Alignment.bottomCenter,
            colors: [Color(0xFF1A1040), AppTheme.bgDark],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(children: [
              const SizedBox(height: 20),
              Row(children: [
                IconButton(
                  icon: const Icon(Icons.close, color: AppTheme.textWhite),
                  onPressed: () => Navigator.pop(context),
                ),
              ]),
              const Spacer(),
              _buildIcon(),
              const SizedBox(height: 32),
              Text(_done ? 'CV Enhanced!' : 'AI is enhancing your CV...',
                style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w700, color: AppTheme.textWhite)),
              const SizedBox(height: 8),
              Text(_done ? 'Your CV is ready!' : 'This may take a few seconds.',
                style: GoogleFonts.poppins(fontSize: 14, color: AppTheme.textGrey)),
              const SizedBox(height: 40),
              if (_error != null)
                _buildError()
              else
                _buildSteps(),
              const Spacer(),
              _buildTip(),
              const SizedBox(height: 32),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _buildIcon() {
    return Container(
      width: 100, height: 100,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppTheme.primary.withOpacity(0.2),
        border: Border.all(color: AppTheme.primary.withOpacity(0.5), width: 2),
      ),
      child: const Icon(Icons.description_rounded, color: AppTheme.accent, size: 48),
    ).animate(onPlay: (c) => c.repeat()).shimmer(duration: 1500.ms, color: AppTheme.accent.withOpacity(0.3));
  }

  Widget _buildSteps() {
    return Column(
      children: _steps.asMap().entries.map((entry) {
        final i = entry.key;
        final isDone = _currentStep > i;
        final isActive = _currentStep == i;
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              width: 24, height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDone ? AppTheme.success : isActive ? AppTheme.primary.withOpacity(0.3) : Colors.transparent,
                border: Border.all(color: isDone ? AppTheme.success : AppTheme.border, width: 1.5),
              ),
              child: isDone ? const Icon(Icons.check, size: 14, color: Colors.white) : null,
            ),
            const SizedBox(width: 14),
            Text(entry.value, style: GoogleFonts.poppins(
              fontSize: 14,
              color: isDone ? AppTheme.textWhite : AppTheme.textMuted,
              fontWeight: isDone ? FontWeight.w500 : FontWeight.w400,
            )),
          ]),
        );
      }).toList(),
    );
  }

  Widget _buildTip() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Icon(Icons.lightbulb_outline, color: AppTheme.accent, size: 20),
        const SizedBox(width: 10),
        Expanded(child: Text(
          'Tip: Our AI is making your CV more professional and increasing your chances of getting hired.',
          style: GoogleFonts.poppins(fontSize: 13, color: AppTheme.textGrey, height: 1.5),
        )),
      ]),
    );
  }

  Widget _buildError() {
    return Column(children: [
      const Icon(Icons.error_outline, color: Colors.redAccent, size: 40),
      const SizedBox(height: 12),
      Text('Could not connect to AI.\nCheck your API Key in ai_service.dart',
        textAlign: TextAlign.center,
        style: GoogleFonts.poppins(color: AppTheme.textGrey, fontSize: 14)),
      const SizedBox(height: 16),
      ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/cv_preview'),
        child: const Text('Continue Without AI')),
    ]);
  }
}
