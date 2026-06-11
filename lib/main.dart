import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme/app_theme.dart';
import 'providers/cv_provider.dart';
import 'screens/welcome_screen.dart';
import 'screens/step1_personal_info.dart';
import 'screens/step2_work_experience.dart';
import 'screens/step3_skills_education.dart';
import 'screens/ai_enhance_screen.dart';
import 'screens/cv_preview_screen.dart';
import 'screens/paywall_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CVProvider(),
      child: const CVProApp(),
    ),
  );
}

class CVProApp extends StatelessWidget {
  const CVProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CVPro AI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      initialRoute: '/',
      routes: {
        '/':           (_) => const WelcomeScreen(),
        '/step1':      (_) => const Step1PersonalInfo(),
        '/step2':      (_) => const Step2WorkExperience(),
        '/step3':      (_) => const Step3SkillsEducation(),
        '/ai_enhance': (_) => const AIEnhanceScreen(),
        '/cv_preview': (_) => const CVPreviewScreen(),
        '/paywall':    (_) => const PaywallScreen(),
      },
    );
  }
}
