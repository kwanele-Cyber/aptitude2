import '../../domain/entities/session_entity.dart';

class SessionModel extends SessionEntity {
  const SessionModel({
    required super.id,
    required super.agreementId,
    required super.startTime,
    required super.endTime,
    required super.location,
    required super.format,
    required super.status,
    required super.attendanceVerified,
    super.notes,
    super.materials,
    super.participants,
    super.participantReadiness,
  });

  factory SessionModel.fromJson(Map<String, dynamic> json, String id) {
    return SessionModel(
      id: id,
      agreementId: json['agreementId'] ?? '',
      startTime: json['startTime'] != null ? DateTime.parse(json['startTime']) : DateTime.now(),
      endTime: json['endTime'] != null ? DateTime.parse(json['endTime']) : DateTime.now(),
      location: json['location'] ?? '',
      format: json['format'] ?? 'online',
      status: json['status'] ?? 'pending_start',
      attendanceVerified: json['attendanceVerified'] ?? false,
      notes: json['notes'],
      materials: List<String>.from(json['materials'] ?? []),
      participants: List<String>.from(json['participants'] ?? []),
      participantReadiness: Map<String, bool>.from(json['participantReadiness'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'agreementId': agreementId,
      'startTime': startTime.toIso8601String(),
      'endTime': endTime.toIso8601String(),
      'location': location,
      'format': format,
      'status': status,
      'attendanceVerified': attendanceVerified,
      'notes': notes,
      'materials': materials,
      'participants': participants,
      'participantReadiness': participantReadiness,
    };
  }
}
