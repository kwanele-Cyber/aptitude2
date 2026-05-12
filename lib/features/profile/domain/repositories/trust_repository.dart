import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';

abstract class ITrustRepository {
  Future<Either<Failure, int>> getTrustCredits(String userId);
  Future<Either<Failure, void>> stakeCredits({
    required String userId,
    required String sessionId,
    required int amount,
  });
  Future<Either<Failure, void>> refundCredits({
    required String userId,
    required String sessionId,
  });
  Future<Either<Failure, void>> forfeitCredits({
    required String userId,
    required String sessionId,
  });
}
