import 'package:equatable/equatable.dart';

class AuditLogEntity extends Equatable {
  final String id;
  final String action;
  final String actorId;
  final String actorName;
  final String actorRole;
  final String detail;
  final String severity; // info, warning, critical
  final DateTime timestamp;

  const AuditLogEntity({
    required this.id,
    required this.action,
    required this.actorId,
    required this.actorName,
    required this.actorRole,
    required this.detail,
    required this.severity,
    required this.timestamp,
  });

  @override
  List<Object?> get props => [
        id,
        action,
        actorId,
        actorName,
        actorRole,
        detail,
        severity,
        timestamp,
      ];
}
