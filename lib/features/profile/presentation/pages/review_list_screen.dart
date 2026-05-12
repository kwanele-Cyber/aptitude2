import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../trust/presentation/providers/review_provider.dart';
import '../../../trust/domain/entities/review_entity.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';

class ReviewListScreen extends StatelessWidget {
  final String mentorName;

  const ReviewListScreen({super.key, required this.mentorName});

  @override
  Widget build(BuildContext context) {
    final reviewProvider = Provider.of<ReviewProvider>(context);
    final reviews = reviewProvider.reviews;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.onBackground),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Reviews for $mentorName',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
      ),
      body: reviewProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : reviews.isEmpty
              ? const Center(child: Text('No reviews yet'))
              : ListView.separated(
                  padding: const EdgeInsets.all(24),
                  itemCount: reviews.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    return _buildReviewCard(context, reviews[index]);
                  },
                ),
    );
  }

  Widget _buildReviewCard(BuildContext context, ReviewEntity review) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                child: Text(review.reviewerName[0], style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(review.reviewerName, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text('Verified Learner', style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
              Row(
                children: List.generate(5, (i) => FaIcon(
                  FontAwesomeIcons.solidStar,
                  color: i < review.rating ? AppColors.secondary : AppColors.outlineVariant,
                  size: 10,
                )),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            review.comment,
            style: const TextStyle(fontSize: 14, height: 1.5, color: AppColors.onSurface),
          ),
          const SizedBox(height: 12),
          Text(
            'March 2026',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
