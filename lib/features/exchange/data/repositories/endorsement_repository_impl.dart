import 'package:aptitude/features/exchange/data/datasources/endorsement_remote_data_source.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/endorsement_entity.dart';
import '../../domain/repositories/endorsement_repository.dart';

class EndorsementRepositoryImpl implements IEndorsementRepository {
  final EndorsementRemoteDataSource remoteDataSource;

  EndorsementRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<EndorsementEntity>>> getEndorsementsForSkill(String skillId) async {
    try {
      final endorsements = await remoteDataSource.getEndorsementsForSkill(skillId);
      return Right(endorsements);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch endorsements: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> vouchForSkill({
    required String skillId,
    required String voucherId,
    required String comment,
  }) async {
    try {
      await remoteDataSource.vouchForSkill(skillId, voucherId, 'Current User', comment);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to vouch for skill: ${e.toString()}'));
    }
  }
}
