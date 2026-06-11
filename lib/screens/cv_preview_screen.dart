import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../providers/cv_provider.dart';

class CVPreviewScreen extends StatefulWidget {
  const CVPreviewScreen({super.key});
  @override
  State<CVPreviewScreen> createState() => _CVPreviewState();
}

class _CVPreviewState extends State<CVPreviewScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Enhanced CV'),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new_rounded), onPressed: () => Navigator.pop(context)),
        actions: [
          IconButton(icon: const Icon(Icons.download_outlined), onPressed: () {}),
          IconButton(icon: const Icon(Icons.share_outlined), onPressed: () {}),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppTheme.primary,
          labelColor: AppTheme.textWhite,
          unselectedLabelColor: AppTheme.textMuted,
          labelStyle: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600),
          tabs: const [Tab(text: 'CV'), Tab(text: 'Cover Letter'), Tab(text: 'Tips')],
        ),
      ),
      body: Consumer<CVProvider>(
        builder: (ctx, provider, _) => TabBarView(
          controller: _tabController,
          children: [
            _CVTab(provider: provider),
            _CoverLetterTab(provider: provider),
            _TipsTab(provider: provider),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(20),
        color: AppTheme.bgDark,
        child: ElevatedButton(
          onPressed: () => Navigator.pushNamed(context, '/paywall'),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.primary,
            minimumSize: const Size(double.infinity, 54),
          ),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Icon(Icons.star_rounded, size: 20),
            const SizedBox(width: 8),
            Text('Upgrade to Premium', style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 16)),
          ]),
        ),
      ),
    );
  }
}

class _CVTab extends StatelessWidget {
  final CVProvider provider;
  const _CVTab({required this.provider});

  @override
  Widget build(BuildContext context) {
    final cv = provider.cv;
    final info = cv.personalInfo;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: AppTheme.primary.withOpacity(0.15), blurRadius: 20, offset: const Offset(0, 4))],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Container(
              width: 56, height: 56,
              decoration: BoxDecoration(color: AppTheme.primary, shape: BoxShape.circle),
              child: Center(child: Text(
                info.fullName.isNotEmpty ? info.fullName[0].toUpperCase() : 'J',
                style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w700))),
            ),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(info.fullName.isNotEmpty ? info.fullName.toUpperCase() : 'JOHN DOE',
                style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.black)),
              Text(info.jobTitle.isNotEmpty ? info.jobTitle : 'Professional',
                style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600])),
            ])),
          ]),
          const Divider(height: 24),
          if (cv.enhancedSummary != null) ...[
            _section('PROFESSIONAL SUMMARY'),
            Text(cv.enhancedSummary!, style: GoogleFonts.poppins(fontSize: 11, color: Colors.black87, height: 1.5)),
            const SizedBox(height: 12),
          ],
          _section('CONTACT'),
          _infoRow(Icons.email_outlined, info.email),
          _infoRow(Icons.phone_outlined, info.phone),
          _infoRow(Icons.location_on_outlined, info.location),
          const SizedBox(height: 12),
          if (cv.workExperiences.isNotEmpty) ...[
            _section('WORK EXPERIENCE'),
            ...cv.workExperiences.map((e) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('${e.title} — ${e.company}', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.black)),
                Text('${e.startDate} - ${e.isPresent ? "Present" : e.endDate}',
                  style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey)),
                ...e.bullets.where((b) => b.isNotEmpty).map((b) => Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const Text('• ', style: TextStyle(color: Colors.black54, fontSize: 11)),
                    Expanded(child: Text(b, style: GoogleFonts.poppins(fontSize: 10, color: Colors.black87, height: 1.4))),
                  ]),
                )),
              ]),
            )),
          ],
          if (cv.skills.isNotEmpty) ...[
            _section('SKILLS'),
            Wrap(spacing: 6, runSpacing: 4,
              children: cv.skills.map((s) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: AppTheme.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(4)),
                child: Text(s, style: GoogleFonts.poppins(fontSize: 10, color: AppTheme.primary, fontWeight: FontWeight.w500)),
              )).toList(),
            ),
          ],
        ]),
      ),
    );
  }

  Widget _section(String title) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Text(title, style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w700,
      color: AppTheme.primary, letterSpacing: 1.2)),
  );

  Widget _infoRow(IconData icon, String text) => text.isEmpty ? const SizedBox() : Padding(
    padding: const EdgeInsets.only(bottom: 3),
    child: Row(children: [
      Icon(icon, size: 12, color: Colors.grey),
      const SizedBox(width: 6),
      Text(text, style: GoogleFonts.poppins(fontSize: 11, color: Colors.black87)),
    ]),
  );
}

class _CoverLetterTab extends StatelessWidget {
  final CVProvider provider;
  const _CoverLetterTab({required this.provider});

  @override
  Widget build(BuildContext context) {
    final letter = provider.cv.coverLetter;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.border)),
        child: Text(
          letter?.isNotEmpty == true ? letter! : 'Dear Hiring Manager,\n\nUpgrade to Premium to generate your personalized cover letter with AI.',
          style: GoogleFonts.poppins(fontSize: 14, color: AppTheme.textGrey, height: 1.8),
        ),
      ),
    );
  }
}

class _TipsTab extends StatelessWidget {
  final CVProvider provider;
  const _TipsTab({required this.provider});

  @override
  Widget build(BuildContext context) {
    final tips = provider.cv.aiTips;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(children: [
        const Icon(Icons.lightbulb_rounded, color: AppTheme.accent, size: 48),
        const SizedBox(height: 16),
        Text('Interview Tips', style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w700, color: AppTheme.textWhite)),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppTheme.border)),
          child: Text(
            tips?.isNotEmpty == true ? tips! : 'Upgrade to Premium to get personalized interview tips from AI.',
            style: GoogleFonts.poppins(fontSize: 14, color: AppTheme.textGrey, height: 1.8),
          ),
        ),
      ]),
    );
  }
}
