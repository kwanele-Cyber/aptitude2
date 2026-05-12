import 'package:flutter/foundation.dart';
import '../../domain/repositories/profile_repository.dart';
import '../../../trust/domain/repositories/review_repository.dart';
import '../../domain/entities/profile_entity.dart';
import '../../../trust/domain/entities/review_entity.dart';

class ProfileProvider with ChangeNotifier {
  final ProfileRepository profileRepository;
  final IReviewRepository reviewRepository;

  ProfileProvider({
    required this.profileRepository,
    required this.reviewRepository,
  });

  ProfileEntity? _profile;
  ProfileEntity? get profile => _profile;

  List<ReviewEntity> _reviews = [];
  List<ReviewEntity> get reviews => _reviews;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> loadProfile(String userId) async {
    _isLoading = true;
    notifyListeners();

    final profileResult = await profileRepository.getProfile(userId);
    profileResult.fold(
      (failure) => _profile = null,
      (profile) => _profile = profile,
    );

    final reviewResult = await reviewRepository.getReviewsForUser(userId);
    reviewResult.fold(
      (failure) => _reviews = [],
      (reviews) => _reviews = reviews,
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<String?> uploadIdentityDocument(
      String userId, String base64Data) async {
    final result =
        await profileRepository.uploadIdentityDocument(userId, base64Data);
    return result.fold((failure) => failure.message, (_) => null);
  }

  Future<String?> uploadExpertiseDocument(
      String userId, String skill, String type, String base64Data) async {
    final result = await profileRepository.uploadExpertiseDocument(
        userId, skill, type, base64Data);
    return result.fold((failure) => failure.message, (_) => null);
  }
}
