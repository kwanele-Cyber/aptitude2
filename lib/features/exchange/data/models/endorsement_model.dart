import '../../domain/entities/endorsement_entity.dart';

class EndorsementModel extends EndorsementEntity {
  const EndorsementModel({
    required super.id,
    required super.skillId,
    required super.voucherId,
    required super.voucherName,
    required super.comment,
    required super.date,
  });

  factory EndorsementModel.fromJson(Map<String, dynamic> json) {
    return EndorsementModel(
      id: json['id'] ?? '',
      skillId: json['skillId'] ?? '',
      voucherId: json['voucherId'] ?? '',
      voucherName: json['voucherName'] ?? '',
      comment: json['comment'] ?? '',
      date: json['date'] != null ? DateTime.parse(json['date']) : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'skillId': skillId,
      'voucherId': voucherId,
      'voucherName': voucherName,
      'comment': comment,
      'date': date.toIso8601String(),
    };
  }
}
