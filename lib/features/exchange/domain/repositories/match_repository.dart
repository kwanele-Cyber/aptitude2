import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/match_entity.dart';

abstract class IMatchRepository {
  Future<Either<Failure, List<MatchEntity>>> getDailyMatches(String userId);
  Future<Either<Failure, List<MatchEntity>>> getMatchRequests(String userId);
  Future<Either<Failure, void>> respondToMatch(String matchId, String status);
  Future<Either<Failure, void>> requestMatch(String skillId, String targetUserId, String message);
}
