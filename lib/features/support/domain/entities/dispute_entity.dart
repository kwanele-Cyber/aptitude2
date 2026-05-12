import 'package:equatable/equatable.dart';

class DisputeEntity extends Equatable {
  final String id;
  final String agreementId;
  final String initiatorId;
  final String reason;
  final String description;
  final DateTime createdAt;
  final String status; // open, under_review, resolved, cancelled
  final String? resolution;

  const DisputeEntity({
    required this.id,
    required this.agreementId,
    required this.initiatorId,
    required this.reason,
    required this.description,
    required this.createdAt,
    required this.status,
    this.resolution,
  });

  @override
  List<Object?> get props => [
        id,
        agreementId,
        initiatorId,
        reason,
        description,
        createdAt,
        status,
        resolution,
      ];
}
