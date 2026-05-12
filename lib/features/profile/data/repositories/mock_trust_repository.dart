import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/repositories/trust_repository.dart';
import '../../../trust/data/datasources/trust_remote_data_source.dart';

class TrustRepositoryImpl implements ITrustRepository {
  final TrustRemoteDataSource remoteDataSource;

  TrustRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, int>> getTrustCredits(String userId) async {
    try {
      final credits = await remoteDataSource.getTrustCredits(userId);
      return Right(credits);
    } catch (e) {
      return Left(ServerFailure('Failed to get trust credits: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> stakeCredits({
    required String userId,
    required String sessionId,
    required int amount,
  }) async {
    try {
      await remoteDataSource.stakeCredits(userId, sessionId, amount);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> refundCredits({
    required String userId,
    required String sessionId,
  }) async {
    try {
      await remoteDataSource.refundCredits(userId, sessionId);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to refund credits: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> forfeitCredits({
    required String userId,
    required String sessionId,
  }) async {
    try {
      await remoteDataSource.forfeitCredits(userId, sessionId);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to forfeit credits: ${e.toString()}'));
    }
  }
}
