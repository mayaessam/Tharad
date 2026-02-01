class ProfileModel {
  final String username;
  final String email;
  final String? image;

  ProfileModel({
    required this.username,
    required this.email,
    this.image,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      username: json['username'],
      email: json['email'],
      image: json['image'],
    );
  }
}
