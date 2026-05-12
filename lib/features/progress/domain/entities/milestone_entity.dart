import 'package:equatable/equatable.dart';

class MilestoneEntity extends Equatable {
  final String id;
  final String userId;
  final String skillId;
  final String title;
  final String description;
  final DateTime achievedAt;
  final String type; // certification, project, assessment, session_count
  final String? imageUrl;

  const MilestoneEntity({
    required this.id,
    required this.userId,
    required this.skillId,
    required this.title,
    required this.description,
    required this.achievedAt,
    required this.type,
    this.imageUrl,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        skillId,
        title,
        description,
        achievedAt,
        type,
        imageUrl,
      ];
}
