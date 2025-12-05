class ResumeModal {
  String name;
  List<dynamic> skills;
  List<dynamic> projects;

  ResumeModal({
    required this.name,
    required this.skills,
    required this.projects,
  });

  factory ResumeModal.fromJson(Map<String, dynamic> json) {
    return ResumeModal(
      name: json['name'],
      skills: json['skills'] ?? [],
      projects: json['projects'] ?? [],
    );
  }
}
