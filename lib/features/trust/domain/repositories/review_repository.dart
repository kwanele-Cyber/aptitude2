import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/review_entity.dart';

abstract class IReviewRepository {
  Future<Either<Failure, List<ReviewEntity>>> getReviewsForUser(String userId);
  Future<Either<Failure, void>> submitReview(ReviewEntity review);
  Future<Either<Failure, void>> respondToReview(String reviewId, String response);
}
