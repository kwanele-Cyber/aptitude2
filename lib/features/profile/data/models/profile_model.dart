import '../../domain/entities/profile_entity.dart';

class ProfileModel extends ProfileEntity {
  const ProfileModel({
    required super.id,
    required super.name,
    super.profileImageUrl,
    required super.trustLevel,
    required super.bio,
    required super.skills,
    required super.impactScore,
    required super.collaborativeHours,
    required super.credibilityScore,
    super.headline,
    super.isVerified,
    super.location,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      profileImageUrl: json['profileImageUrl'],
      trustLevel: json['trustLevel'] ?? '',
      bio: json['bio'] ?? '',
      skills: List<String>.from(json['skills'] ?? []),
      impactScore: json['impactScore'] ?? 0,
      collaborativeHours: json['collaborativeHours'] ?? 0,
      credibilityScore: (json['credibilityScore'] as num?)?.toDouble() ?? 0.0,
      headline: json['headline'],
      isVerified: json['isVerified'] ?? false,
      location: json['location'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'profileImageUrl': profileImageUrl,
      'trustLevel': trustLevel,
      'bio': bio,
      'skills': skills,
      'impactScore': impactScore,
      'collaborativeHours': collaborativeHours,
      'credibilityScore': credibilityScore,
      'headline': headline,
      'isVerified': isVerified,
      'location': location,
    };
  }
}
