import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/endorsement_entity.dart';

abstract class IEndorsementRepository {
  Future<Either<Failure, List<EndorsementEntity>>> getEndorsementsForSkill(String skillId);
  Future<Either<Failure, void>> vouchForSkill({
    required String skillId,
    required String voucherId,
    required String comment,
  });
}
