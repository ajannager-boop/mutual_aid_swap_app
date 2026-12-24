class UserModel {
  final String uid;
  final String name;
  final String email;
  final String photoUrl;
  final List<String> skills;
  final String locationLabel;
  final double rating;
  final int helpGiven;
  final int helpReceived;
  final DateTime createdAt;

  UserModel({
    required this.uid,
    required this.name,
    this.email = '',
    this.photoUrl = '',
    List<String>? skills,
    this.locationLabel = '',
    this.rating = 0,
    this.helpGiven = 0,
    this.helpReceived = 0,
    DateTime? createdAt,
  })  : skills = skills ?? const [],
        createdAt = createdAt ?? DateTime.now();

  UserModel copyWith({
    String? uid,
    String? name,
    String? email,
    String? photoUrl,
    List<String>? skills,
    String? locationLabel,
    double? rating,
    int? helpGiven,
    int? helpReceived,
    DateTime? createdAt,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      name: name ?? this.name,
      email: email ?? this.email,
      photoUrl: photoUrl ?? this.photoUrl,
      skills: skills ?? this.skills,
      locationLabel: locationLabel ?? this.locationLabel,
      rating: rating ?? this.rating,
      helpGiven: helpGiven ?? this.helpGiven,
      helpReceived: helpReceived ?? this.helpReceived,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'uid': uid,
        'name': name,
        'email': email,
        'photoUrl': photoUrl,
        'skills': skills,
        'locationLabel': locationLabel,
        'rating': rating,
        'helpGiven': helpGiven,
        'helpReceived': helpReceived,
        'createdAt': createdAt.toIso8601String(),
      };

  factory UserModel.fromJson(Map<String, dynamic> json, {String? uid}) {
    return UserModel(
      uid: uid ?? (json['uid'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      email: (json['email'] ?? '').toString(),
      photoUrl: (json['photoUrl'] ?? '').toString(),
      skills: (json['skills'] as List<dynamic>? ?? const [])
          .map((e) => e.toString())
          .toList(),
      locationLabel: (json['locationLabel'] ?? '').toString(),
      rating: (json['rating'] is num) ? (json['rating'] as num).toDouble() : 0,
      helpGiven: (json['helpGiven'] is num) ? (json['helpGiven'] as num).toInt() : 0,
      helpReceived: (json['helpReceived'] is num) ? (json['helpReceived'] as num).toInt() : 0,
      createdAt: DateTime.tryParse((json['createdAt'] ?? '').toString()) ?? DateTime.now(),
    );
  }
}