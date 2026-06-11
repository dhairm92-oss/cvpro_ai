class CVModel {
  PersonalInfo personalInfo;
  List<WorkExperience> workExperiences;
  List<String> skills;
  List<Education> educations;
  List<Language> languages;
  String? enhancedSummary;
  String? coverLetter;
  String? aiTips;

  CVModel({
    PersonalInfo? personalInfo,
    List<WorkExperience>? workExperiences,
    List<String>? skills,
    List<Education>? educations,
    List<Language>? languages,
    this.enhancedSummary,
    this.coverLetter,
    this.aiTips,
  })  : personalInfo = personalInfo ?? PersonalInfo(),
        workExperiences = workExperiences ?? [WorkExperience()],
        skills = skills ?? [],
        educations = educations ?? [Education()],
        languages = languages ?? [Language(name: 'English', level: 'Fluent')];
}

class PersonalInfo {
  String fullName;
  String email;
  String phone;
  String location;
  String jobTitle;

  PersonalInfo({
    this.fullName = '',
    this.email = '',
    this.phone = '',
    this.location = '',
    this.jobTitle = '',
  });
}

class WorkExperience {
  String title;
  String company;
  String startDate;
  String endDate;
  bool isPresent;
  List<String> bullets;

  WorkExperience({
    this.title = '',
    this.company = '',
    this.startDate = '',
    this.endDate = '',
    this.isPresent = true,
    List<String>? bullets,
  }) : bullets = bullets ?? [''];
}

class Education {
  String degree;
  String institution;
  String startYear;
  String endYear;

  Education({
    this.degree = '',
    this.institution = '',
    this.startYear = '',
    this.endYear = '',
  });
}

class Language {
  String name;
  String level;

  Language({this.name = '', this.level = 'Fluent'});
}
