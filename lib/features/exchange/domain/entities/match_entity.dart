import 'package:equatable/equatable.dart';

class MatchEntity extends Equatable {
  final String id;
  final String matchedSkillId;
  final String targetSkillId;
  final String targetUserId;
  final String targetUserName;
  final String targetSkillTitle;
  final String targetSkillCategory;
  final String targetSkillLevel;
  final String targetSkillFormat;
  final int targetTrustScore;
  final bool targetIsVerified;
  final double distance;
  final int score;
  final String status; // pending, accepted, rejected
  final String? message;
  final DateTime createdAt;

  const MatchEntity({
    required this.id,
    required this.matchedSkillId,
    required this.targetSkillId,
    required this.targetUserId,
    required this.targetUserName,
    required this.targetSkillTitle,
    required this.targetSkillCategory,
    required this.targetSkillLevel,
    required this.targetSkillFormat,
    required this.targetTrustScore,
    required this.targetIsVerified,
    required this.distance,
    required this.score,
    required this.status,
    this.message,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
        id,
        matchedSkillId,
        targetSkillId,
        targetUserId,
        targetUserName,
        targetSkillTitle,
        targetSkillCategory,
        targetSkillLevel,
        targetSkillFormat,
        targetTrustScore,
        targetIsVerified,
        distance,
        score,
        status,
        message,
        createdAt,
      ];
}
