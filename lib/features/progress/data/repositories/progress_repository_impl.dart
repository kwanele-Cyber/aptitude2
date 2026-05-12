import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/milestone_entity.dart';
import '../../domain/entities/progress_entity.dart';
import '../../domain/repositories/progress_repository.dart';
import '../datasources/progress_remote_data_source.dart';
import '../models/milestone_model.dart';
import '../models/progress_model.dart';

class ProgressRepositoryImpl implements IProgressRepository {
  final ProgressRemoteDataSource remoteDataSource;

  ProgressRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<ProgressEntity>>> getUserProgress(String userId) async {
    try {
      final progress = await remoteDataSource.getUserProgress(userId);
      return Right(progress);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch user progress: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<MilestoneEntity>>> getUserMilestones(String userId) async {
    try {
      final milestones = await remoteDataSource.getUserMilestones(userId);
      return Right(milestones);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch user milestones: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> updateProgress(ProgressEntity progress) async {
    try {
      final model = ProgressModel(
        id: progress.id,
        userId: progress.userId,
        skillId: progress.skillId,
        status: progress.status,
        hoursSpent: progress.hoursSpent,
        sessionsCompleted: progress.sessionsCompleted,
        goals: progress.goals,
        lastActivityAt: progress.lastActivityAt,
      );
      await remoteDataSource.updateProgress(model);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to update progress: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> addMilestone(MilestoneEntity milestone) async {
    try {
      final model = MilestoneModel(
        id: milestone.id,
        userId: milestone.userId,
        skillId: milestone.skillId,
        title: milestone.title,
        description: milestone.description,
        achievedAt: milestone.achievedAt,
        type: milestone.type,
        imageUrl: milestone.imageUrl,
      );
      await remoteDataSource.addMilestone(model);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to add milestone: ${e.toString()}'));
    }
  }
}
