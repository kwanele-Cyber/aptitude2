import 'package:equatable/equatable.dart';

class ReviewEntity extends Equatable {
  final String id;
  final String reviewerId;
  final String reviewerName;
  final String? reviewerImageUrl;
  final String revieweeId;
  final String skillId;
  final double rating;
  final String comment;
  final DateTime createdAt;
  final String? response;

  const ReviewEntity({
    required this.id,
    required this.reviewerId,
    required this.reviewerName,
    this.reviewerImageUrl,
    required this.revieweeId,
    required this.skillId,
    required this.rating,
    required this.comment,
    required this.createdAt,
    this.response,
  });

  @override
  List<Object?> get props => [
        id,
        reviewerId,
        reviewerName,
        reviewerImageUrl,
        revieweeId,
        skillId,
        rating,
        comment,
        createdAt,
        response,
      ];
}
