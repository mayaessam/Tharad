class HomeModel {
  final String headerTitle;
  final String aboutTitle;
  final String aboutContent;
  final String workTitle;
  final List<WorkFeature> workFeatures;

  HomeModel({
    required this.headerTitle,
    required this.aboutTitle,
    required this.aboutContent,
    required this.workTitle,
    required this.workFeatures,
  });

  factory HomeModel.fromJson(Map<String, dynamic> json) {
    return HomeModel(
      headerTitle: json['header_title'] ?? '',
      aboutTitle: json['about_title'] ?? '',
      aboutContent: json['about_content'] ?? '',
      workTitle: json['work_title'] ?? '',
      workFeatures: (json['work_features'] as List? ?? [])
          .map((e) => WorkFeature.fromJson(e))
          .toList(),
    );
  }
}

class WorkFeature {
  final String title;

  WorkFeature({required this.title});

  factory WorkFeature.fromJson(Map<String, dynamic> json) {
    return WorkFeature(
      title: json['title'] ?? '',
    );
  }
}
