import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../features/support/domain/entities/report_entity.dart';
import '../../../../features/support/domain/entities/dispute_entity.dart';
import '../../domain/entities/audit_log_entity.dart';
import '../../domain/repositories/admin_repository.dart';
import '../datasources/admin_remote_data_source.dart';

class AdminRepositoryImpl implements IAdminRepository {
  final AdminRemoteDataSource remoteDataSource;

  AdminRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<AuditLogEntity>>> getAuditLogs() async {
    try {
      final logs = await remoteDataSource.getAuditLogs();
      return Right(logs);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch audit logs: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<ReportEntity>>> getPendingReports() async {
    try {
      final reports = await remoteDataSource.getPendingReports();
      return Right(reports);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch pending reports: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<DisputeEntity>>> getActiveDisputes() async {
    try {
      final disputes = await remoteDataSource.getActiveDisputes();
      return Right(disputes);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch active disputes: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> resolveReport(String reportId, String status) async {
    try {
      await remoteDataSource.resolveReport(reportId, status);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to resolve report: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> resolveDispute(String disputeId, String resolution) async {
    try {
      await remoteDataSource.resolveDispute(disputeId, resolution);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to resolve dispute: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getPlatformMetrics() async {
    try {
      final metrics = await remoteDataSource.getPlatformMetrics();
      return Right(metrics);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch platform metrics: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<Map<String, dynamic>>>> getUsers() async {
    try {
      final users = await remoteDataSource.getUsers();
      return Right(users);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch users: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<Map<String, dynamic>>>> getAllMatches() async {
    try {
      final matches = await remoteDataSource.getAllMatches();
      return Right(matches);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch matches: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<Map<String, dynamic>>>> getAllSessions() async {
    try {
      final sessions = await remoteDataSource.getAllSessions();
      return Right(sessions);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch sessions: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> updateSkill(String id, Map<String, dynamic> data) async {
    try {
      await remoteDataSource.updateSkill(id, data);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to update skill: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteSkill(String id) async {
    try {
      await remoteDataSource.deleteSkill(id);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to delete skill: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> updateMatch(String id, Map<String, dynamic> data) async {
    try {
      await remoteDataSource.updateMatch(id, data);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to update match: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteMatch(String id) async {
    try {
      await remoteDataSource.deleteMatch(id);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to delete match: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> updateSession(String id, Map<String, dynamic> data) async {
    try {
      await remoteDataSource.updateSession(id, data);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to update session: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteSession(String id) async {
    try {
      await remoteDataSource.deleteSession(id);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to delete session: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> updateUser(String id, Map<String, dynamic> data) async {
    try {
      await remoteDataSource.updateUser(id, data);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to update user: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteUser(String id) async {
    try {
      await remoteDataSource.deleteUser(id);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to delete user: ${e.toString()}'));
    }
  }
}
