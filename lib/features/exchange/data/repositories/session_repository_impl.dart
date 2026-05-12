import 'dart:async';
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/session_entity.dart';
import '../../domain/repositories/session_repository.dart';
import '../datasources/session_remote_data_source.dart';
import '../models/session_model.dart';

class SessionRepositoryImpl implements ISessionRepository {
  final SessionRemoteDataSource remoteDataSource;

  SessionRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<SessionEntity>>> getSessions(
    String agreementId,
  ) async {
    try {
      final sessions = await remoteDataSource.getSessions(agreementId);
      return Right(sessions);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch sessions: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> scheduleSession(SessionEntity session) async {
    try {
      final model = SessionModel(
        id: session.id,
        agreementId: session.agreementId,
        startTime: session.startTime,
        endTime: session.endTime,
        location: session.location,
        format: session.format,
        status: session.status,
        attendanceVerified: session.attendanceVerified,
        notes: session.notes,
        materials: session.materials,
        participants: session.participants,
        participantReadiness: session.participantReadiness,
      );
      await remoteDataSource.scheduleSession(model);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to schedule session: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> updateSessionStatus(
    String sessionId,
    String status,
  ) async {
    try {
      await remoteDataSource.updateSessionStatus(sessionId, status);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to update session: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> verifyAttendance(String sessionId) async {
    try {
      await remoteDataSource.verifyAttendance(sessionId);
      return const Right(null);
    } catch (e) {
      return Left(
        ServerFailure('Failed to verify attendance: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Either<Failure, SessionEntity>> createSession(
    String agreementId,
    String userId1,
    String userId2,
  ) async {
    try {
      final session = await remoteDataSource.createSession(
        agreementId,
        userId1,
        userId2,
      );
      return Right(session);
    } catch (e) {
      return Left(ServerFailure('Failed to create session: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> markSessionReady(
    String sessionId,
    String userId,
  ) async {
    try {
      await remoteDataSource.markSessionReady(sessionId, userId);
      return const Right(null);
    } catch (e) {
      return Left(
        ServerFailure('Failed to mark session ready: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Either<Failure, SessionEntity>> endSession(String sessionId) async {
    try {
      final session = await remoteDataSource.endSession(sessionId);
      return Right(session);
    } catch (e) {
      return Left(ServerFailure('Failed to end session: ${e.toString()}'));
    }
  }

  @override
  Stream<Either<Failure, SessionEntity>> streamSession(String sessionId) {
    return remoteDataSource
        .streamSession(sessionId)
        .map((session) => Right<Failure, SessionEntity>(session))
        .handleError(
          (e) => Left<Failure, SessionEntity>(ServerFailure(e.toString())),
        );
  }

  @override
  Future<Either<Failure, SessionEntity>> startSession(String sessionId) async {
    try {
      final session = await remoteDataSource.startSession(sessionId);
      return Right(session);
    } catch (e) {
      return Left(ServerFailure('Failed to start session: ${e.toString()}'));
    }
  }
}
