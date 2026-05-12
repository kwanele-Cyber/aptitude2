import 'package:firebase_database/firebase_database.dart';
import '../models/review_model.dart';

abstract class ReviewRemoteDataSource {
  Future<List<ReviewModel>> getReviewsForUser(String userId);
  Future<void> submitReview(ReviewModel review);
  Future<void> respondToReview(String reviewId, String response);
}

class ReviewRemoteDataSourceImpl implements ReviewRemoteDataSource {
  final DatabaseReference _db;

  ReviewRemoteDataSourceImpl({DatabaseReference? db})
      : _db = db ?? FirebaseDatabase.instance.ref();

  @override
  Future<List<ReviewModel>> getReviewsForUser(String userId) async {
    final snapshot = await _db.child('reviews').get();
    if (!snapshot.exists || snapshot.value == null) return [];

    final reviews = <ReviewModel>[];
    final data = Map<String, dynamic>.from(snapshot.value as Map);
    data.forEach((key, value) {
      final review = ReviewModel.fromJson(Map<String, dynamic>.from(value as Map), key);
      if (review.revieweeId == userId) {
        reviews.add(review);
      }
    });
    reviews.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return reviews;
  }

  @override
  Future<void> submitReview(ReviewModel review) async {
    final ref = _db.child('reviews').push();
    await ref.set(review.toJson());
  }

  @override
  Future<void> respondToReview(String reviewId, String response) async {
    await _db.child('reviews/$reviewId/response').set(response);
  }
}
