import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/audit_log_entity.dart';
import 'package:aptitude/features/support/domain/entities/report_entity.dart';
import 'package:aptitude/features/support/domain/entities/dispute_entity.dart';

abstract class IAdminRepository {
  Future<Either<Failure, List<AuditLogEntity>>> getAuditLogs();
  Future<Either<Failure, List<ReportEntity>>> getPendingReports();
  Future<Either<Failure, List<DisputeEntity>>> getActiveDisputes();
  Future<Either<Failure, void>> resolveReport(String reportId, String status);
  Future<Either<Failure, void>> resolveDispute(String disputeId, String resolution);
  Future<Either<Failure, Map<String, dynamic>>> getPlatformMetrics();
  Future<Either<Failure, List<Map<String, dynamic>>>> getUsers();
  Future<Either<Failure, List<Map<String, dynamic>>>> getAllMatches();
  Future<Either<Failure, List<Map<String, dynamic>>>> getAllSessions();

  // CRUD Operations
  Future<Either<Failure, void>> updateSkill(String id, Map<String, dynamic> data);
  Future<Either<Failure, void>> deleteSkill(String id);
  Future<Either<Failure, void>> updateMatch(String id, Map<String, dynamic> data);
  Future<Either<Failure, void>> deleteMatch(String id);
  Future<Either<Failure, void>> updateSession(String id, Map<String, dynamic> data);
  Future<Either<Failure, void>> deleteSession(String id);
  Future<Either<Failure, void>> updateUser(String id, Map<String, dynamic> data);
  Future<Either<Failure, void>> deleteUser(String id);
}
