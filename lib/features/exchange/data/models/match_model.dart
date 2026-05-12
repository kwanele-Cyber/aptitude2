import '../../domain/entities/match_entity.dart';

class MatchModel extends MatchEntity {
  const MatchModel({
    required super.id,
    required super.matchedSkillId,
    required super.targetSkillId,
    required super.targetUserId,
    required super.targetUserName,
    required super.targetSkillTitle,
    required super.targetSkillCategory,
    required super.targetSkillLevel,
    required super.targetSkillFormat,
    required super.targetTrustScore,
    required super.targetIsVerified,
    required super.distance,
    required super.score,
    required super.status,
    super.message,
    required super.createdAt,
  });

  factory MatchModel.fromJson(Map<String, dynamic> json, String id) {
    return MatchModel(
      id: id,
      matchedSkillId: json['matchedSkillId'] ?? '',
      targetSkillId: json['targetSkillId'] ?? '',
      targetUserId: json['targetUserId'] ?? '',
      targetUserName: json['targetUserName'] ?? '',
      targetSkillTitle: json['targetSkillTitle'] ?? '',
      targetSkillCategory: json['targetSkillCategory'] ?? '',
      targetSkillLevel: json['targetSkillLevel'] ?? '',
      targetSkillFormat: json['targetSkillFormat'] ?? '',
      targetTrustScore: json['targetTrustScore'] ?? 0,
      targetIsVerified: json['targetIsVerified'] ?? false,
      distance: (json['distance'] as num?)?.toDouble() ?? 0.0,
      score: json['score'] ?? 0,
      status: json['status'] ?? 'pending',
      message: json['message'],
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt']) 
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'matchedSkillId': matchedSkillId,
      'targetSkillId': targetSkillId,
      'targetUserId': targetUserId,
      'targetUserName': targetUserName,
      'targetSkillTitle': targetSkillTitle,
      'targetSkillCategory': targetSkillCategory,
      'targetSkillLevel': targetSkillLevel,
      'targetSkillFormat': targetSkillFormat,
      'targetTrustScore': targetTrustScore,
      'targetIsVerified': targetIsVerified,
      'distance': distance,
      'score': score,
      'status': status,
      'message': message,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
