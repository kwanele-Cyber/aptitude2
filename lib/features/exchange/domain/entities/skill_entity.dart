import 'package:equatable/equatable.dart';

class SkillEntity extends Equatable {
  final String id;
  final String title;
  final String mentorName;
  final String category;
  final double rating;
  final int reviews;
  final String trustLevel;
  final double credibilityBoost;
  final String? description;
  final String? imageUrl;
  final String? duration;
  final List<String> benefits;

  const SkillEntity({
    required this.id,
    required this.title,
    required this.mentorName,
    required this.category,
    required this.rating,
    required this.reviews,
    required this.trustLevel,
    required this.credibilityBoost,
    this.description,
    this.imageUrl,
    this.duration,
    this.benefits = const [],
  });

  @override
  List<Object?> get props => [id, title, mentorName, category, rating, reviews, trustLevel, credibilityBoost, description, imageUrl, duration, benefits];
}
