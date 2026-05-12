import '../../domain/entities/progress_entity.dart';

class ProgressModel extends ProgressEntity {
  const ProgressModel({
    required super.id,
    required super.userId,
    required super.skillId,
    required super.status,
    required super.hoursSpent,
    required super.sessionsCompleted,
    required super.goals,
    required super.lastActivityAt,
  });

  factory ProgressModel.fromJson(Map<String, dynamic> json, String id) {
    return ProgressModel(
      id: id,
      userId: json['userId'] ?? '',
      skillId: json['skillId'] ?? '',
      status: json['status'] ?? 'learning',
      hoursSpent: json['hoursSpent'] ?? 0,
      sessionsCompleted: json['sessionsCompleted'] ?? 0,
      goals: List<String>.from(json['goals'] ?? []),
      lastActivityAt: json['lastActivityAt'] != null ? DateTime.parse(json['lastActivityAt']) : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'skillId': skillId,
      'status': status,
      'hoursSpent': hoursSpent,
      'sessionsCompleted': sessionsCompleted,
      'goals': goals,
      'lastActivityAt': lastActivityAt.toIso8601String(),
    };
  }
}
