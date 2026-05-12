import 'package:equatable/equatable.dart';

class AgreementEntity extends Equatable {
  final String id;
  final String matchId;
  final String providerId;
  final String receiverId;
  final String skillId;
  final String terms;
  final String duration;
  final String frequency;
  final String status; // pending, accepted, countered, rejected
  final DateTime createdAt;
  final DateTime? updatedAt;
  final String? rejectedReason;
  final String? counteredBy;
  final String initiatorName;
  final String responderName;
  final String initiatorSkillTitle;
  final String responderSkillTitle;

  const AgreementEntity({
    required this.id,
    required this.matchId,
    required this.providerId,
    required this.receiverId,
    required this.skillId,
    required this.terms,
    required this.duration,
    required this.frequency,
    required this.status,
    required this.createdAt,
    this.updatedAt,
    this.rejectedReason,
    this.counteredBy,
    this.initiatorName = '',
    this.responderName = '',
    this.initiatorSkillTitle = '',
    this.responderSkillTitle = '',
  });

  @override
  List<Object?> get props => [
        id,
        matchId,
        providerId,
        receiverId,
        skillId,
        terms,
        duration,
        frequency,
        status,
        createdAt,
        updatedAt,
        rejectedReason,
        counteredBy,
        initiatorName,
        responderName,
        initiatorSkillTitle,
        responderSkillTitle,
      ];
}
