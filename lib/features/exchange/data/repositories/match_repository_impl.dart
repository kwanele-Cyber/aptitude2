import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/match_entity.dart';
import '../../domain/repositories/match_repository.dart';
import '../datasources/match_remote_data_source.dart';

class MatchRepositoryImpl implements IMatchRepository {
  final MatchRemoteDataSource remoteDataSource;

  MatchRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<MatchEntity>>> getDailyMatches(String userId) async {
    try {
      final matches = await remoteDataSource.getDailyMatches(userId);
      return Right(matches);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch daily matches: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<MatchEntity>>> getMatchRequests(String userId) async {
    try {
      final matches = await remoteDataSource.getMatchRequests(userId);
      return Right(matches);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch match requests: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> respondToMatch(String matchId, String status) async {
    try {
      await remoteDataSource.respondToMatch(matchId, status);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to respond to match: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> requestMatch(String skillId, String targetUserId, String message) async {
    try {
      await remoteDataSource.requestMatch(skillId, targetUserId, message);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to request match: ${e.toString()}'));
    }
  }
}
