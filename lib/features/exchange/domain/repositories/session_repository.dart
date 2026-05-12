import 'dart:async';
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/session_entity.dart';

abstract class ISessionRepository {
  Future<Either<Failure, List<SessionEntity>>> getSessions(String agreementId);
  Future<Either<Failure, void>> scheduleSession(SessionEntity session);
  Future<Either<Failure, void>> updateSessionStatus(String sessionId, String status);
  Future<Either<Failure, void>> verifyAttendance(String sessionId);
  Future<Either<Failure, SessionEntity>> createSession(String agreementId, String userId1, String userId2);
  Future<Either<Failure, void>> markSessionReady(String sessionId, String userId);
  Future<Either<Failure, SessionEntity>> endSession(String sessionId);
  Future<Either<Failure, SessionEntity>> startSession(String sessionId);
  Stream<Either<Failure, SessionEntity>> streamSession(String sessionId);
}
