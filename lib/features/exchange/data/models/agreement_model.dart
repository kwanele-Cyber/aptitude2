import '../../domain/entities/agreement_entity.dart';

class AgreementModel extends AgreementEntity {
  const AgreementModel({
    required super.id,
    required super.matchId,
    required super.providerId,
    required super.receiverId,
    required super.skillId,
    required super.terms,
    required super.duration,
    required super.frequency,
    required super.status,
    required super.createdAt,
    super.updatedAt,
    super.rejectedReason,
    super.counteredBy,
    super.initiatorName,
    super.responderName,
    super.initiatorSkillTitle,
    super.responderSkillTitle,
  });

  factory AgreementModel.fromJson(Map<String, dynamic> json, String id) {
    return AgreementModel(
      id: id,
      matchId: json['matchId'] ?? '',
      providerId: json['providerId'] ?? json['initiatorId'] ?? '',
      receiverId: json['receiverId'] ?? json['partnerId'] ?? '',
      skillId: json['skillId'] ?? json['initiatorSkillId'] ?? json['partnerSkillId'] ?? '',
      terms: json['terms'] ?? json['notes'] ?? '',
      duration: json['duration'] ?? '',
      frequency: json['frequency'] ?? '',
      status: json['status'] ?? 'pending',
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : DateTime.now(),
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
      rejectedReason: json['rejectedReason'],
      counteredBy: json['counteredBy'],
      initiatorName: json['initiatorName'] ?? '',
      responderName: json['responderName'] ?? '',
      initiatorSkillTitle: json['initiatorSkillTitle'] ?? '',
      responderSkillTitle: json['responderSkillTitle'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'matchId': matchId,
      'providerId': providerId,
      'initiatorId': providerId,
      'initiatorName': initiatorName,
      'receiverId': receiverId,
      'partnerId': receiverId,
      'partnerName': responderName,
      'skillId': skillId,
      'initiatorSkillId': skillId,
      'initiatorSkillTitle': initiatorSkillTitle,
      'partnerSkillId': '',
      'partnerSkillTitle': responderSkillTitle,
      'terms': terms,
      'notes': terms,
      'duration': duration,
      'frequency': frequency,
      'sessionsCount': 0,
      'status': status,
      'rejectedReason': rejectedReason,
      'counteredBy': counteredBy,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }
}
