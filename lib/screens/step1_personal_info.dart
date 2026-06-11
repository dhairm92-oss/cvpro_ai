import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../providers/cv_provider.dart';
import '../models/cv_model.dart';
import '../widgets/step_header.dart';

class Step1PersonalInfo extends StatefulWidget {
  const Step1PersonalInfo({super.key});
  @override
  State<Step1PersonalInfo> createState() => _Step1State();
}

class _Step1State extends State<Step1PersonalInfo> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _locationCtrl = TextEditingController();
  final _titleCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    final info = context.read<CVProvider>().cv.personalInfo;
    _nameCtrl.text = info.fullName;
    _emailCtrl.text = info.email;
    _phoneCtrl.text = info.phone;
    _locationCtrl.text = info.location;
    _titleCtrl.text = info.jobTitle;
  }

  void _save() {
    context.read<CVProvider>().updatePersonalInfo(PersonalInfo(
      fullName: _nameCtrl.text,
      email: _emailCtrl.text,
      phone: _phoneCtrl.text,
      location: _locationCtrl.text,
      jobTitle: _titleCtrl.text,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 8),
              StepHeader(currentStep: 1, title: 'Create Your CV', onSave: _save),
              const SizedBox(height: 28),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Personal Information', style: GoogleFonts.poppins(
                        fontSize: 20, fontWeight: FontWeight.w700, color: AppTheme.textWhite)),
                      const SizedBox(height: 24),
                      _field(_nameCtrl, 'Full Name', Icons.person_outline_rounded),
                      _field(_emailCtrl, 'Email', Icons.email_outlined),
                      _field(_phoneCtrl, 'Phone', Icons.phone_outlined, type: TextInputType.phone),
                      _field(_locationCtrl, 'Location', Icons.location_on_outlined),
                      _field(_titleCtrl, 'Job Title', Icons.work_outline_rounded),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () { _save(); Navigator.pushNamed(context, '/step2'); },
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  const Text('Next'),
                  const SizedBox(width: 8),
                  const Icon(Icons.arrow_forward_rounded, size: 20),
                ]),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(TextEditingController ctrl, String label, IconData icon, {TextInputType? type}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: ctrl,
        keyboardType: type,
        style: const TextStyle(color: AppTheme.textWhite),
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, size: 20),
        ),
      ),
    );
  }
}
