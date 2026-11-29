# CVPro AI — AI-Powered CV Builder

A Flutter app that helps users build a professional CV step by step, then
uses an AI model to improve the wording of their experience and skills
before exporting a polished result.

---

## ✨ Features

- Guided, step-by-step CV builder (personal info → experience → skills/education)
- AI-assisted rewriting of experience bullet points
- Live CV preview before export
- Clean, themeable UI

---

## 🛠️ Built With

- Flutter / Dart
- Provider — state management
- An LLM API (Claude/OpenAI-compatible) for the AI rewriting step

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK
- An API key from your AI provider of choice

### Installation

```bash
git clone https://github.com/dhairm92-oss/cvpro_ai.git
cd cvpro_ai
flutter pub get
```

### Configuration

This project calls an LLM API to enhance CV content. **Do not commit a real
API key to source control.** Instead, pass it at build/run time, e.g.:

```bash
flutter run --dart-define=AI_API_KEY=your_key_here
```

and read it in `lib/services/ai_service.dart` via
`String.fromEnvironment('AI_API_KEY')` instead of a hardcoded constant.

---

## 📂 Project Structure

```
lib/
├── main.dart
├── theme/app_theme.dart
├── models/cv_model.dart
├── providers/cv_provider.dart
├── services/ai_service.dart
└── screens/
    ├── welcome_screen.dart
    ├── step1_personal_info.dart
    ├── step2_work_experience.dart
    ├── step3_skills_education.dart
    ├── ai_enhance_screen.dart
    ├── cv_preview_screen.dart
    └── paywall_screen.dart
```

---

## 👨‍💻 Developer

**Mohammed Dhair** — Flutter Developer
[Upwork](https://www.upwork.com/freelancers/mohammeddhair) · [GitHub](https://github.com/dhairm92-oss)

---

## 📄 License

Built as a personal portfolio project.
