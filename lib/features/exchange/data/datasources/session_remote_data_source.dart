import 'dart:async';
import 'package:firebase_database/firebase_database.dart';
import '../models/session_model.dart';

abstract class SessionRemoteDataSource {
  Future<List<SessionModel>> getSessions(String agreementId);
  Future<void> scheduleSession(SessionModel session);
  Future<void> updateSessionStatus(String sessionId, String status);
  Future<void> verifyAttendance(String sessionId);
  Future<SessionModel> createSession(
    String agreementId,
    String userId1,
    String userId2,
  );
  Future<void> markSessionReady(String sessionId, String userId);
  Future<SessionModel> endSession(String sessionId);
  Stream<SessionModel> streamSession(String sessionId);

  Future<SessionModel> startSession(String sessionId);
}

class SessionRemoteDataSourceImpl implements SessionRemoteDataSource {
  final DatabaseReference _db;

  SessionRemoteDataSourceImpl({DatabaseReference? db})
    : _db = db ?? FirebaseDatabase.instance.ref();

  @override
  Future<List<SessionModel>> getSessions(String agreementId) async {
    final snapshot = await _db.child('sessions').get();
    if (!snapshot.exists || snapshot.value == null) return [];

    final sessions = <SessionModel>[];
    final data = Map<String, dynamic>.from(snapshot.value as Map);
    data.forEach((key, value) {
      final session = SessionModel.fromJson(
        Map<String, dynamic>.from(value as Map),
        key,
      );
      if (session.agreementId == agreementId) {
        sessions.add(session);
      }
    });
    return sessions;
  }

  @override
  Future<void> scheduleSession(SessionModel session) async {
    final ref = _db.child('sessions').push();
    await ref.set(session.toJson());
  }

  @override
  Future<void> updateSessionStatus(String sessionId, String status) async {
    await _db.child('sessions/$sessionId/status').set(status);
  }

  @override
  Future<void> verifyAttendance(String sessionId) async {
    await _db.child('sessions/$sessionId/attendanceVerified').set(true);
  }

  @override
  Future<SessionModel> createSession(
    String agreementId,
    String userId1,
    String userId2,
  ) async {
    final session = SessionModel(
      id: '',
      agreementId: agreementId,
      startTime: DateTime.now(),
      endTime: DateTime.now().add(const Duration(hours: 1)),
      location: 'Online',
      format: 'online',
      status: 'pending_start',
      attendanceVerified: false,
      participants: [userId1, userId2],
      participantReadiness: {userId1: false, userId2: false},
    );
    final ref = _db.child('sessions').push();
    await ref.set(session.toJson());
    return SessionModel.fromJson({
      ...session.toJson(),
      'startTime': session.startTime.toIso8601String(),
      'endTime': session.endTime.toIso8601String(),
    }, ref.key!);
  }

  @override
  Future<void> markSessionReady(String sessionId, String userId) async {
    await _db
        .child('sessions/$sessionId/participantReadiness/$userId')
        .set(true);
  }

  @override
  Future<SessionModel> endSession(String sessionId) async {
    await _db.child('sessions/$sessionId/status').set('completed');
    await _db.child('sessions/$sessionId/attendanceVerified').set(true);

    final snapshot = await _db.child('sessions/$sessionId').get();
    if (snapshot.exists && snapshot.value is Map) {
      return SessionModel.fromJson(
        Map<String, dynamic>.from(snapshot.value as Map),
        sessionId,
      );
    }
    return SessionModel(
      id: sessionId,
      agreementId: '',
      startTime: DateTime.now().subtract(const Duration(hours: 1)),
      endTime: DateTime.now(),
      location: 'Online',
      format: 'online',
      status: 'completed',
      attendanceVerified: true,
    );
  }

  @override
  Stream<SessionModel> streamSession(String sessionId) {
    return _db.child('sessions/$sessionId').onValue.map((event) {
      if (event.snapshot.value == null) {
        return SessionModel(
          id: sessionId,
          agreementId: '',
          startTime: DateTime.now(),
          endTime: DateTime.now(),
          location: '',
          format: 'online',
          status: 'cancelled',
          attendanceVerified: false,
        );
      }
      return SessionModel.fromJson(
        Map<String, dynamic>.from(event.snapshot.value as Map),
        sessionId,
      );
    });
  }

  @override
  Future<SessionModel> startSession(String sessionId) async {
    final startTime = DateTime.now().toIso8601String();
    await _db.child('sessions/$sessionId').update({
      'status': 'active',
      'startTime': startTime,
    });

    final snapshot = await _db.child('sessions/$sessionId').get();
    if (snapshot.exists && snapshot.value is Map) {
      return SessionModel.fromJson(
        Map<String, dynamic>.from(snapshot.value as Map),
        sessionId,
      );
    }
    throw Exception('Session not found after starting');
  }
}
