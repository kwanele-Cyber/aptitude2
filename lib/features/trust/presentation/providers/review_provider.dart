import 'package:flutter/foundation.dart';
import '../../../trust/domain/repositories/review_repository.dart';
import '../../../trust/domain/entities/review_entity.dart';

class ReviewProvider with ChangeNotifier {
  final IReviewRepository reviewRepository;

  ReviewProvider({required this.reviewRepository});

  List<ReviewEntity> _reviews = [];
  List<ReviewEntity> get reviews => _reviews;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> loadReviews(String userId) async {
    _isLoading = true;
    notifyListeners();

    final result = await reviewRepository.getReviewsForUser(userId);
    result.fold(
      (failure) => _reviews = [],
      (reviews) => _reviews = reviews,
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<void> submitReview(ReviewEntity review) async {
    _isLoading = true;
    notifyListeners();

    final result = await reviewRepository.submitReview(review);
    result.fold(
      (failure) => null,
      (_) => null,
    );

    _isLoading = false;
    notifyListeners();
  }
}
