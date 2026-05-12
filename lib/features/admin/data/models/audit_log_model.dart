import '../../domain/entities/audit_log_entity.dart';

class AuditLogModel extends AuditLogEntity {
  const AuditLogModel({
    required super.id,
    required super.action,
    required super.actorId,
    required super.actorName,
    required super.actorRole,
    required super.detail,
    required super.severity,
    required super.timestamp,
  });

  factory AuditLogModel.fromJson(Map<String, dynamic> json, String id) {
    return AuditLogModel(
      id: id,
      action: json['action'] ?? '',
      actorId: json['actorId'] ?? '',
      actorName: json['actorName'] ?? '',
      actorRole: json['actorRole'] ?? '',
      detail: json['detail'] ?? '',
      severity: json['severity'] ?? 'info',
      timestamp: json['timestamp'] != null ? DateTime.parse(json['timestamp']) : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'action': action,
      'actorId': actorId,
      'actorName': actorName,
      'actorRole': actorRole,
      'detail': detail,
      'severity': severity,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}
