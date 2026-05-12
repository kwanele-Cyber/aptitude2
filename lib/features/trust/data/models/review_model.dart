import '../../domain/entities/review_entity.dart';

class ReviewModel extends ReviewEntity {
  const ReviewModel({
    required super.id,
    required super.reviewerId,
    required super.reviewerName,
    super.reviewerImageUrl,
    required super.revieweeId,
    required super.skillId,
    required super.rating,
    required super.comment,
    required super.createdAt,
    super.response,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json, String id) {
    return ReviewModel(
      id: id,
      reviewerId: json['reviewerId'] ?? '',
      reviewerName: json['reviewerName'] ?? '',
      reviewerImageUrl: json['reviewerImageUrl'],
      revieweeId: json['revieweeId'] ?? '',
      skillId: json['skillId'] ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      comment: json['comment'] ?? '',
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : DateTime.now(),
      response: json['response'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'reviewerId': reviewerId,
      'reviewerName': reviewerName,
      'reviewerImageUrl': reviewerImageUrl,
      'revieweeId': revieweeId,
      'skillId': skillId,
      'rating': rating,
      'comment': comment,
      'createdAt': createdAt.toIso8601String(),
      'response': response,
    };
  }
}
