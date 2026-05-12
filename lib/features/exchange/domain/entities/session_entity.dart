import 'package:equatable/equatable.dart';

class SessionEntity extends Equatable {
  final String id;
  final String agreementId;
  final DateTime startTime;
  final DateTime endTime;
  final String location;
  final String format; // online, inPerson
  final String status; // pending_start, active, completed, cancelled
  final bool attendanceVerified;
  final String? notes;
  final List<String> materials;
  final List<String> participants;
  final Map<String, bool> participantReadiness;

  const SessionEntity({
    required this.id,
    required this.agreementId,
    required this.startTime,
    required this.endTime,
    required this.location,
    required this.format,
    required this.status,
    required this.attendanceVerified,
    this.notes,
    this.materials = const [],
    this.participants = const [],
    this.participantReadiness = const {},
  });

  @override
  List<Object?> get props => [
        id,
        agreementId,
        startTime,
        endTime,
        location,
        format,
        status,
        attendanceVerified,
        notes,
        materials,
        participants,
        participantReadiness,
      ];
}
