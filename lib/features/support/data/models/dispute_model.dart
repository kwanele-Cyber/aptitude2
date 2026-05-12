import '../../domain/entities/dispute_entity.dart';

class DisputeModel extends DisputeEntity {
  const DisputeModel({
    required super.id,
    required super.agreementId,
    required super.initiatorId,
    required super.reason,
    required super.description,
    required super.createdAt,
    required super.status,
    super.resolution,
  });

  factory DisputeModel.fromJson(Map<String, dynamic> json, String id) {
    return DisputeModel(
      id: id,
      agreementId: json['agreementId'] ?? '',
      initiatorId: json['initiatorId'] ?? '',
      reason: json['reason'] ?? '',
      description: json['description'] ?? '',
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : DateTime.now(),
      status: json['status'] ?? 'open',
      resolution: json['resolution'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'agreementId': agreementId,
      'initiatorId': initiatorId,
      'reason': reason,
      'description': description,
      'createdAt': createdAt.toIso8601String(),
      'status': status,
      'resolution': resolution,
    };
  }
}
