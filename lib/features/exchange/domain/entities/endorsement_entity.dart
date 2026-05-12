import 'package:equatable/equatable.dart';

class EndorsementEntity extends Equatable {
  final String id;
  final String skillId;
  final String voucherId;
  final String voucherName;
  final String comment;
  final DateTime date;

  const EndorsementEntity({
    required this.id,
    required this.skillId,
    required this.voucherId,
    required this.voucherName,
    required this.comment,
    required this.date,
  });

  @override
  List<Object?> get props => [id, skillId, voucherId, voucherName, comment, date];
}
