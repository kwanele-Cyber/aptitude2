import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/review_entity.dart';
import '../../domain/repositories/review_repository.dart';
import '../datasources/review_remote_data_source.dart';
import '../models/review_model.dart';

class ReviewRepositoryImpl implements IReviewRepository {
  final ReviewRemoteDataSource remoteDataSource;

  ReviewRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<ReviewEntity>>> getReviewsForUser(String userId) async {
    try {
      final reviews = await remoteDataSource.getReviewsForUser(userId);
      return Right(reviews);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch reviews: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> submitReview(ReviewEntity review) async {
    try {
      final model = ReviewModel(
        id: review.id,
        reviewerId: review.reviewerId,
        reviewerName: review.reviewerName,
        reviewerImageUrl: review.reviewerImageUrl,
        revieweeId: review.revieweeId,
        skillId: review.skillId,
        rating: review.rating,
        comment: review.comment,
        createdAt: review.createdAt,
        response: review.response,
      );
      await remoteDataSource.submitReview(model);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to submit review: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> respondToReview(String reviewId, String response) async {
    try {
      await remoteDataSource.respondToReview(reviewId, response);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to respond to review: ${e.toString()}'));
    }
  }
}
