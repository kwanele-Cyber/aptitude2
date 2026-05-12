import '../../domain/entities/skill_entity.dart';

class SkillModel extends SkillEntity {
  const SkillModel({
    required super.id,
    required super.title,
    required super.mentorName,
    required super.category,
    required super.rating,
    required super.reviews,
    required super.trustLevel,
    required super.credibilityBoost,
    super.description,
    super.imageUrl,
    super.duration,
    super.benefits,
  });

  factory SkillModel.fromJson(Map<String, dynamic> json) {
    return SkillModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      mentorName: json['mentorName'] ?? '',
      category: json['category'] ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      reviews: json['reviews'] ?? 0,
      trustLevel: json['trustLevel'] ?? '',
      credibilityBoost: (json['credibilityBoost'] as num?)?.toDouble() ?? 0.0,
      description: json['description'],
      imageUrl: json['imageUrl'],
      duration: json['duration'],
      benefits: List<String>.from(json['benefits'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'mentorName': mentorName,
      'category': category,
      'rating': rating,
      'reviews': reviews,
      'trustLevel': trustLevel,
      'credibilityBoost': credibilityBoost,
      'description': description,
      'imageUrl': imageUrl,
      'duration': duration,
      'benefits': benefits,
    };
  }
}
