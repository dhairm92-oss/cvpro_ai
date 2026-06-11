import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../providers/cv_provider.dart';
import '../models/cv_model.dart';
import '../widgets/step_header.dart';

class Step2WorkExperience extends StatefulWidget {
  const Step2WorkExperience({super.key});
  @override
  State<Step2WorkExperience> createState() => _Step2State();
}

class _Step2State extends State<Step2WorkExperience> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(children: [
            const SizedBox(height: 8),
            StepHeader(currentStep: 2, title: 'Create Your CV'),
            const SizedBox(height: 28),
            Expanded(
              child: Consumer<CVProvider>(
                builder: (context, provider, _) {
                  return SingleChildScrollView(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Work Experience', style: GoogleFonts.poppins(
                        fontSize: 20, fontWeight: FontWeight.w700, color: AppTheme.textWhite)),
                      const SizedBox(height: 20),
                      ...provider.cv.workExperiences.asMap().entries.map((entry) =>
                        _ExperienceCard(index: entry.key, experience: entry.value)),
                      const SizedBox(height: 12),
                      _addButton(context, '+ Add Experience', () => provider.addWorkExperience()),
                      const SizedBox(height: 32),
                    ]),
                  );
                },
              ),
            ),
            Row(children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Back'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/step3'),
                  child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    const Text('Next'), const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward_rounded, size: 20),
                  ]),
                ),
              ),
            ]),
            const SizedBox(height: 20),
          ]),
        ),
      ),
    );
  }

  Widget _addButton(BuildContext context, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          border: Border.all(color: AppTheme.primary, width: 1.5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text(label, style: GoogleFonts.poppins(
            color: AppTheme.accent, fontSize: 14, fontWeight: FontWeight.w600)),
        ),
      ),
    );
  }
}

class _ExperienceCard extends StatefulWidget {
  final int index;
  final WorkExperience experience;
  const _ExperienceCard({required this.index, required this.experience});
  @override
  State<_ExperienceCard> createState() => _ExperienceCardState();
}

class _ExperienceCardState extends State<_ExperienceCard> {
  late TextEditingController _titleCtrl;
  late TextEditingController _companyCtrl;
  late TextEditingController _startCtrl;
  late TextEditingController _endCtrl;
  late List<TextEditingController> _bulletCtrls;
  bool _isPresent = true;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.experience.title);
    _companyCtrl = TextEditingController(text: widget.experience.company);
    _startCtrl = TextEditingController(text: widget.experience.startDate);
    _endCtrl = TextEditingController(text: widget.experience.endDate);
    _isPresent = widget.experience.isPresent;
    _bulletCtrls = widget.experience.bullets.map((b) => TextEditingController(text: b)).toList();
  }

  void _update() {
    context.read<CVProvider>().updateWorkExperience(widget.index, WorkExperience(
      title: _titleCtrl.text,
      company: _companyCtrl.text,
      startDate: _startCtrl.text,
      endDate: _endCtrl.text,
      isPresent: _isPresent,
      bullets: _bulletCtrls.map((c) => c.text).toList(),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(width: 10, height: 10, decoration: const BoxDecoration(
            color: AppTheme.primary, shape: BoxShape.circle)),
          const SizedBox(width: 8),
          Expanded(child: Text(_titleCtrl.text.isEmpty ? 'New Experience' : _titleCtrl.text,
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: AppTheme.textWhite))),
          IconButton(
            icon: const Icon(Icons.more_horiz, color: AppTheme.textGrey),
            onPressed: () => context.read<CVProvider>().removeWorkExperience(widget.index),
          ),
        ]),
        const SizedBox(height: 12),
        _field(_titleCtrl, 'Job Title'),
        _field(_companyCtrl, 'Company'),
        Row(children: [
          Expanded(child: _field(_startCtrl, 'Start Date', hint: 'Jan 2021')),
          const SizedBox(width: 12),
          Expanded(child: _isPresent
            ? Container(
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                decoration: BoxDecoration(color: AppTheme.bgInput, borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.border)),
                child: Text('Present', style: GoogleFonts.poppins(color: AppTheme.accent, fontWeight: FontWeight.w500)))
            : _field(_endCtrl, 'End Date', hint: 'Dec 2023')),
        ]),
        Row(children: [
          Switch(value: _isPresent, onChanged: (v) => setState(() { _isPresent = v; _update(); }),
            activeColor: AppTheme.primary),
          Text('Currently Working Here', style: GoogleFonts.poppins(fontSize: 13, color: AppTheme.textGrey)),
        ]),
        const SizedBox(height: 8),
        Text('Responsibilities', style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.textGrey)),
        const SizedBox(height: 8),
        ..._bulletCtrls.asMap().entries.map((e) => Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(children: [
            const Text('•', style: TextStyle(color: AppTheme.accent, fontSize: 18)),
            const SizedBox(width: 8),
            Expanded(child: TextFormField(
              controller: e.value,
              onChanged: (_) => _update(),
              style: const TextStyle(color: AppTheme.textWhite, fontSize: 13),
              decoration: const InputDecoration(hintText: 'Describe your responsibility...', contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12)),
            )),
            if (_bulletCtrls.length > 1)
              IconButton(icon: const Icon(Icons.close, size: 16, color: AppTheme.textMuted),
                onPressed: () => setState(() { _bulletCtrls.removeAt(e.key); _update(); })),
          ]),
        )),
        TextButton.icon(
          onPressed: () => setState(() { _bulletCtrls.add(TextEditingController()); }),
          icon: const Icon(Icons.add, size: 16, color: AppTheme.accent),
          label: Text('Add Point', style: GoogleFonts.poppins(color: AppTheme.accent, fontSize: 13)),
        ),
      ]),
    );
  }

  Widget _field(TextEditingController ctrl, String label, {String? hint}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextFormField(
        controller: ctrl,
        onChanged: (_) => _update(),
        style: const TextStyle(color: AppTheme.textWhite, fontSize: 14),
        decoration: InputDecoration(labelText: label, hintText: hint,
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14)),
      ),
    );
  }
}
