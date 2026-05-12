import '../../domain/entities/milestone_entity.dart';

class MilestoneModel extends MilestoneEntity {
  const MilestoneModel({
    required super.id,
    required super.userId,
    required super.skillId,
    required super.title,
    required super.description,
    required super.achievedAt,
    required super.type,
    super.imageUrl,
  });

  factory MilestoneModel.fromJson(Map<String, dynamic> json, String id) {
    return MilestoneModel(
      id: id,
      userId: json['userId'] ?? '',
      skillId: json['skillId'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      achievedAt: json['achievedAt'] != null ? DateTime.parse(json['achievedAt']) : DateTime.now(),
      type: json['type'] ?? 'general',
      imageUrl: json['imageUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'skillId': skillId,
      'title': title,
      'description': description,
      'achievedAt': achievedAt.toIso8601String(),
      'type': type,
      'imageUrl': imageUrl,
    };
  }
}
