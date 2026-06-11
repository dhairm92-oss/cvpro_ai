# CVPro AI - تطبيق بناء CV بالذكاء الاصطناعي

## خطوات التشغيل

### 1. افتح المشروع في VS Code
```
cd cvpro_ai
code .
```

### 2. ثبّت المكتبات
```
flutter pub get
```

### 3. أضف API Key تبعك
افتح الملف: `lib/services/ai_service.dart`
غيّر هاد السطر:
```dart
static const String _apiKey = 'YOUR_ANTHROPIC_API_KEY';
```
احصل على API Key مجاني من: https://console.anthropic.com

### 4. شغّل التطبيق
```
flutter run
```

---

## هيكل المشروع
```
lib/
├── main.dart                    # نقطة البداية
├── theme/app_theme.dart         # الألوان والتصميم
├── models/cv_model.dart         # بيانات الـ CV
├── providers/cv_provider.dart   # إدارة الحالة
├── services/ai_service.dart     # تكامل الـ AI
└── screens/
    ├── welcome_screen.dart      # شاشة البداية
    ├── step1_personal_info.dart # المعلومات الشخصية
    ├── step2_work_experience.dart # الخبرات
    ├── step3_skills_education.dart # المهارات والتعليم
    ├── ai_enhance_screen.dart   # تحسين الـ AI
    ├── cv_preview_screen.dart   # معاينة الـ CV
    └── paywall_screen.dart      # صفحة الدفع
```

---

## الخطوة التالية - النشر على Google Play
1. سجّل في Google Play Console: https://play.google.com/console ($25 مرة وحدة)
2. `flutter build appbundle`
3. ارفع الـ .aab على المتجر
4. ابدأ تكسب!

---

## لمساعدة أو أسئلة
راجع Claude AI دائماً للمساعدة في أي مشكلة.
