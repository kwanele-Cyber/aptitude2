import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/dispute_entity.dart';
import '../../domain/entities/report_entity.dart';
import '../../domain/repositories/support_repository.dart';
import '../datasources/support_remote_data_source.dart';
import '../models/dispute_model.dart';
import '../models/report_model.dart';

class SupportRepositoryImpl implements ISupportRepository {
  final SupportRemoteDataSource remoteDataSource;

  SupportRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, void>> submitReport(ReportEntity report) async {
    try {
      final model = ReportModel(
        id: report.id,
        reporterId: report.reporterId,
        reportedUserId: report.reportedUserId,
        relatedId: report.relatedId,
        reason: report.reason,
        description: report.description,
        createdAt: report.createdAt,
        status: report.status,
      );
      await remoteDataSource.submitReport(model);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to submit report: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> openDispute(DisputeEntity dispute) async {
    try {
      final model = DisputeModel(
        id: dispute.id,
        agreementId: dispute.agreementId,
        initiatorId: dispute.initiatorId,
        reason: dispute.reason,
        description: dispute.description,
        createdAt: dispute.createdAt,
        status: dispute.status,
        resolution: dispute.resolution,
      );
      await remoteDataSource.openDispute(model);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to open dispute: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<ReportEntity>>> getMyReports(String userId) async {
    try {
      final reports = await remoteDataSource.getMyReports(userId);
      return Right(reports);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch reports: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<DisputeEntity>>> getMyDisputes(String userId) async {
    try {
      final disputes = await remoteDataSource.getMyDisputes(userId);
      return Right(disputes);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch disputes: ${e.toString()}'));
    }
  }
}
