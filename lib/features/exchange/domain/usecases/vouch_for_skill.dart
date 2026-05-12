import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../repositories/endorsement_repository.dart';

class VouchForSkill {
  final IEndorsementRepository repository;

  VouchForSkill(this.repository);

  Future<Either<Failure, void>> call({
    required String skillId,
    required String voucherId,
    required String comment,
  }) async {
    if (comment.length < 10) {
      return const Left(ServerFailure('Vouch comment must be at least 10 characters long'));
    }
    return await repository.vouchForSkill(
      skillId: skillId,
      voucherId: voucherId,
      comment: comment,
    );
  }
}
