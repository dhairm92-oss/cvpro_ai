import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../providers/cv_provider.dart';
import '../models/cv_model.dart';
import '../widgets/step_header.dart';

class Step3SkillsEducation extends StatefulWidget {
  const Step3SkillsEducation({super.key});
  @override
  State<Step3SkillsEducation> createState() => _Step3State();
}

class _Step3State extends State<Step3SkillsEducation> {
  final _skillCtrl = TextEditingController();
  final _langCtrl = TextEditingController();
  String _selectedLevel = 'Fluent';
  final List<String> _levels = ['Native', 'Fluent', 'Intermediate', 'Basic'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(children: [
            const SizedBox(height: 8),
            StepHeader(currentStep: 3, title: 'Create Your CV'),
            const SizedBox(height: 28),
            Expanded(
              child: Consumer<CVProvider>(
                builder: (ctx, provider, _) => SingleChildScrollView(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Additional Information', style: GoogleFonts.poppins(
                      fontSize: 20, fontWeight: FontWeight.w700, color: AppTheme.textWhite)),
                    const SizedBox(height: 24),
                    _sectionTitle('Skills'),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8, runSpacing: 8,
                      children: [
                        ...provider.cv.skills.map((s) => _chip(s, onDelete: () => provider.removeSkill(s))),
                        _addSkillChip(provider),
                      ],
                    ),
                    const SizedBox(height: 24),
                    _sectionTitle('Education'),
                    const SizedBox(height: 12),
                    ...provider.cv.educations.asMap().entries.map((e) =>
                      _EducationCard(index: e.key, education: e.value)),
                    _addBtn('+ Add Education', () => provider.addEducation()),
                    const SizedBox(height: 24),
                    _sectionTitle('Languages'),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8, runSpacing: 8,
                      children: provider.cv.languages.asMap().entries.map((e) =>
                        _chip('${e.value.name} (${e.value.level})',
                          onDelete: () => provider.removeLanguage(e.key))).toList(),
                    ),
                    const SizedBox(height: 12),
                    _addLanguageRow(provider),
                    const SizedBox(height: 32),
                  ]),
                ),
              ),
            ),
            Row(children: [
              Expanded(child: OutlinedButton(onPressed: () => Navigator.pop(context), child: const Text('Back'))),
              const SizedBox(width: 12),
              Expanded(child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/ai_enhance'),
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  const Text('Next'), const SizedBox(width: 8),
                  const Icon(Icons.arrow_forward_rounded, size: 20),
                ]),
              )),
            ]),
            const SizedBox(height: 20),
          ]),
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) => Text(title,
    style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: AppTheme.textWhite));

  Widget _chip(String label, {VoidCallback? onDelete}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(color: AppTheme.chipBg, borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.border)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Text(label, style: GoogleFonts.poppins(fontSize: 13, color: AppTheme.textWhite)),
        if (onDelete != null) ...[
          const SizedBox(width: 6),
          GestureDetector(onTap: onDelete,
            child: const Icon(Icons.close, size: 14, color: AppTheme.textMuted)),
        ],
      ]),
    );
  }

  Widget _addSkillChip(CVProvider provider) {
    return SizedBox(
      width: 140,
      child: TextFormField(
        controller: _skillCtrl,
        style: const TextStyle(color: AppTheme.textWhite, fontSize: 13),
        decoration: InputDecoration(
          hintText: '+ Add Skill',
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: const BorderSide(color: AppTheme.primary)),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: const BorderSide(color: AppTheme.primary)),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: const BorderSide(color: AppTheme.primary, width: 1.5)),
        ),
        onFieldSubmitted: (v) { provider.addSkill(v); _skillCtrl.clear(); },
      ),
    );
  }

  Widget _addBtn(String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(top: 8),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(border: Border.all(color: AppTheme.primary, width: 1.5),
          borderRadius: BorderRadius.circular(12)),
        child: Center(child: Text(label, style: GoogleFonts.poppins(color: AppTheme.accent, fontWeight: FontWeight.w600, fontSize: 14))),
      ),
    );
  }

  Widget _addLanguageRow(CVProvider provider) {
    return Row(children: [
      Expanded(child: TextFormField(
        controller: _langCtrl,
        style: const TextStyle(color: AppTheme.textWhite, fontSize: 14),
        decoration: const InputDecoration(hintText: 'Language', contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12)),
      )),
      const SizedBox(width: 8),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(color: AppTheme.bgInput, borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.border)),
        child: DropdownButton<String>(
          value: _selectedLevel, dropdownColor: AppTheme.bgCard,
          underline: const SizedBox(),
          style: GoogleFonts.poppins(color: AppTheme.textWhite, fontSize: 13),
          items: _levels.map((l) => DropdownMenuItem(value: l, child: Text(l))).toList(),
          onChanged: (v) => setState(() => _selectedLevel = v!),
        ),
      ),
      const SizedBox(width: 8),
      ElevatedButton(
        onPressed: () {
          if (_langCtrl.text.isNotEmpty) {
            provider.addLanguage(Language(name: _langCtrl.text, level: _selectedLevel));
            _langCtrl.clear();
          }
        },
        style: ElevatedButton.styleFrom(minimumSize: const Size(60, 48), padding: EdgeInsets.zero),
        child: const Icon(Icons.add),
      ),
    ]);
  }
}

class _EducationCard extends StatefulWidget {
  final int index;
  final Education education;
  const _EducationCard({required this.index, required this.education});
  @override
  State<_EducationCard> createState() => _EducationCardState();
}

class _EducationCardState extends State<_EducationCard> {
  late TextEditingController _degreeCtrl, _instCtrl, _startCtrl, _endCtrl;

  @override
  void initState() {
    super.initState();
    _degreeCtrl = TextEditingController(text: widget.education.degree);
    _instCtrl = TextEditingController(text: widget.education.institution);
    _startCtrl = TextEditingController(text: widget.education.startYear);
    _endCtrl = TextEditingController(text: widget.education.endYear);
  }

  void _update() => context.read<CVProvider>().updateEducation(widget.index,
    Education(degree: _degreeCtrl.text, institution: _instCtrl.text,
      startYear: _startCtrl.text, endYear: _endCtrl.text));

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.border)),
      child: Column(children: [
        Row(children: [
          Expanded(child: Text(_degreeCtrl.text.isEmpty ? 'New Education' : _degreeCtrl.text,
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: AppTheme.textWhite, fontSize: 14))),
          IconButton(icon: const Icon(Icons.more_horiz, color: AppTheme.textGrey, size: 20),
            onPressed: () => context.read<CVProvider>().removeEducation(widget.index)),
        ]),
        _f(_degreeCtrl, 'Degree / Certificate'),
        _f(_instCtrl, 'Institution'),
        Row(children: [
          Expanded(child: _f(_startCtrl, 'Start Year', hint: '2017')),
          const SizedBox(width: 10),
          Expanded(child: _f(_endCtrl, 'End Year', hint: '2021')),
        ]),
      ]),
    );
  }

  Widget _f(TextEditingController c, String label, {String? hint}) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: TextFormField(
      controller: c, onChanged: (_) => _update(),
      style: const TextStyle(color: AppTheme.textWhite, fontSize: 13),
      decoration: InputDecoration(labelText: label, hintText: hint,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12)),
    ),
  );
}
