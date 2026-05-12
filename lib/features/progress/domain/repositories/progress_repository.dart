import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/progress_entity.dart';
import '../entities/milestone_entity.dart';

abstract class IProgressRepository {
  Future<Either<Failure, List<ProgressEntity>>> getUserProgress(String userId);
  Future<Either<Failure, List<MilestoneEntity>>> getUserMilestones(String userId);
  Future<Either<Failure, void>> updateProgress(ProgressEntity progress);
  Future<Either<Failure, void>> addMilestone(MilestoneEntity milestone);
}
