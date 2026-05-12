import 'package:equatable/equatable.dart';

class ReportEntity extends Equatable {
  final String id;
  final String reporterId;
  final String reportedUserId;
  final String? relatedId; // messageId, skillId, sessionId
  final String reason;
  final String description;
  final DateTime createdAt;
  final String status; // pending, reviewed, resolved, dismissed

  const ReportEntity({
    required this.id,
    required this.reporterId,
    required this.reportedUserId,
    this.relatedId,
    required this.reason,
    required this.description,
    required this.createdAt,
    required this.status,
  });

  @override
  List<Object?> get props => [
        id,
        reporterId,
        reportedUserId,
        relatedId,
        reason,
        description,
        createdAt,
        status,
      ];
}
