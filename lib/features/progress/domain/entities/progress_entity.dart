import 'package:equatable/equatable.dart';

class ProgressEntity extends Equatable {
  final String id;
  final String userId;
  final String skillId;
  final String status; // learning, mastering, mastered
  final int hoursSpent;
  final int sessionsCompleted;
  final List<String> goals;
  final DateTime lastActivityAt;

  const ProgressEntity({
    required this.id,
    required this.userId,
    required this.skillId,
    required this.status,
    required this.hoursSpent,
    required this.sessionsCompleted,
    required this.goals,
    required this.lastActivityAt,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        skillId,
        status,
        hoursSpent,
        sessionsCompleted,
        goals,
        lastActivityAt,
      ];
}
