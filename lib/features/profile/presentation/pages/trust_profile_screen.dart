import 'package:aptitude/features/trust/domain/entities/review_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../providers/profile_provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';

class TrustProfileScreen extends StatelessWidget {
  const TrustProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final profileProvider = Provider.of<ProfileProvider>(context);
    final profile = profileProvider.profile;
    final reviews = profileProvider.reviews;

    if (profileProvider.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (profile == null) {
      return const Scaffold(
        body: Center(child: Text('Profile not found')),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.onBackground),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.share, color: AppColors.onBackground),
            onPressed: () {
              Clipboard.setData(ClipboardData(
                text: 'Check out ${profile.name} on Aptitude!',
              ));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Profile link copied to clipboard!'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings, color: AppColors.onBackground),
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Header
            Row(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: NetworkImage(profile.profileImageUrl ?? 'https://via.placeholder.com/150'),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        profile.name,
                        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        profile.headline ?? '',
                        style: const TextStyle(color: AppColors.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            if (profile.isVerified)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const FaIcon(FontAwesomeIcons.shield, size: 14, color: AppColors.primary),
                    const SizedBox(width: 8),
                    Text(
                      profile.trustLevel,
                      style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            TextButton.icon(
              onPressed: () => context.push('/verification'),
              icon: const FaIcon(FontAwesomeIcons.circleCheck, size: 14),
              label: const Text('Manage Verification'),
            ),
            const SizedBox(height: 32),
            // Trust & Impact Stats
            Row(
              children: [
                _buildStatCard(context, 'Trust Score', profile.impactScore.toString(), FontAwesomeIcons.bolt, AppColors.secondary),
                const SizedBox(width: 16),
                _buildStatCard(context, 'Collab Hours', profile.collaborativeHours.toString(), FontAwesomeIcons.clock, AppColors.primary),
              ],
            ),
            const SizedBox(height: 32),
            // Bio
            _buildSectionHeader(context, 'About'),
            const SizedBox(height: 12),
            Text(
              profile.bio,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColors.onSurfaceVariant),
            ),
            const SizedBox(height: 32),
            // Skills
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildSectionHeader(context, 'Expertise'),
                IconButton(
                  icon: const Icon(
                    Icons.edit_outlined,
                    size: 20,
                    color: AppColors.primary,
                  ),
                  onPressed: () => context.push('/edit-skills'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: profile.skills.map((skill) => _buildSkillChip(skill, AppColors.primary)).toList(),
            ),
            const SizedBox(height: 32),
            // Reviews Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildSectionHeader(context, 'Recent Reviews'),
                TextButton(
                  onPressed: () => context.push('/reviews', extra: {'mentorName': profile.name}),
                  child: const Text('View All'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (reviews.isNotEmpty)
              _buildReviewPreview(reviews.first)
            else
              const Text('No reviews yet'),
            const SizedBox(height: 32),
            // Activity Section
            _buildSectionHeader(context, 'Recent Activity'),
            const SizedBox(height: 16),
            _buildActivityItem(
              context,
              'Mentored Sarah J. in Flutter Basics',
              '2 days ago',
              '+10 Trust',
            ),
            _buildActivityItem(
              context,
              'Completed UI Review for Project Aptitude',
              '1 week ago',
              '+25 Trust',
            ),
            const SizedBox(height: 16),
            Center(
              child: TextButton.icon(
                onPressed: () => context.push('/impact'),
                icon: const Icon(Icons.analytics_outlined),
                label: const Text('View Detailed Impact'),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(BuildContext context, String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FaIcon(icon, color: color, size: 20),
            const SizedBox(height: 16),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            Text(
              label,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppColors.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
    );
  }

  Widget _buildSkillChip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12),
      ),
    );
  }

  Widget _buildReviewPreview(ReviewEntity review) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 16, 
                backgroundImage: review.reviewerImageUrl != null ? NetworkImage(review.reviewerImageUrl!) : null,
                backgroundColor: AppColors.secondary,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(review.reviewerName, style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
              Row(
                children: List.generate(5, (index) => FaIcon(
                  FontAwesomeIcons.solidStar, 
                  color: index < review.rating ? AppColors.secondary : AppColors.outlineVariant, 
                  size: 10,
                )),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '"${review.comment}"',
            style: const TextStyle(fontStyle: FontStyle.italic, color: AppColors.onSurfaceVariant, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityItem(BuildContext context, String title, String date, String points) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 32,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text(date, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          Text(points, style: const TextStyle(color: AppColors.secondary, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
