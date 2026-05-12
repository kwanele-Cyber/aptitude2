import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/report_entity.dart';
import '../entities/dispute_entity.dart';

abstract class ISupportRepository {
  Future<Either<Failure, void>> submitReport(ReportEntity report);
  Future<Either<Failure, void>> openDispute(DisputeEntity dispute);
  Future<Either<Failure, List<ReportEntity>>> getMyReports(String userId);
  Future<Either<Failure, List<DisputeEntity>>> getMyDisputes(String userId);
}
