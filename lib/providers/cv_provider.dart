import 'package:flutter/foundation.dart';
import '../models/cv_model.dart';

class CVProvider extends ChangeNotifier {
  CVModel _cv = CVModel();
  bool _isPremium = false;
  int _currentStep = 0;

  CVModel get cv => _cv;
  bool get isPremium => _isPremium;
  int get currentStep => _currentStep;

  void setStep(int step) { _currentStep = step; notifyListeners(); }

  void updatePersonalInfo(PersonalInfo info) { _cv.personalInfo = info; notifyListeners(); }

  void addWorkExperience() { _cv.workExperiences.add(WorkExperience()); notifyListeners(); }
  void removeWorkExperience(int i) { _cv.workExperiences.removeAt(i); notifyListeners(); }
  void updateWorkExperience(int i, WorkExperience e) { _cv.workExperiences[i] = e; notifyListeners(); }

  void addSkill(String s) { if (!_cv.skills.contains(s) && s.isNotEmpty) { _cv.skills.add(s); notifyListeners(); } }
  void removeSkill(String s) { _cv.skills.remove(s); notifyListeners(); }

  void addEducation() { _cv.educations.add(Education()); notifyListeners(); }
  void removeEducation(int i) { _cv.educations.removeAt(i); notifyListeners(); }
  void updateEducation(int i, Education e) { _cv.educations[i] = e; notifyListeners(); }

  void addLanguage(Language l) { _cv.languages.add(l); notifyListeners(); }
  void removeLanguage(int i) { _cv.languages.removeAt(i); notifyListeners(); }

  void setEnhancedContent({String? summary, String? coverLetter, String? tips}) {
    _cv.enhancedSummary = summary;
    _cv.coverLetter = coverLetter;
    _cv.aiTips = tips;
    notifyListeners();
  }

  void setPremium(bool v) { _isPremium = v; notifyListeners(); }
  void reset() { _cv = CVModel(); _currentStep = 0; notifyListeners(); }
}
