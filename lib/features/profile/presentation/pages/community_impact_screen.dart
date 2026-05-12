import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../progress/presentation/providers/progress_provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';

class CommunityImpactScreen extends StatelessWidget {
  const CommunityImpactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final progressProvider = Provider.of<ProgressProvider>(context);
    final milestones = progressProvider.milestones;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.onBackground),
          onPressed: () => context.pop(),
        ),
        title: const Text('Community Impact', style: TextStyle(color: AppColors.onBackground)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Your Contribution',
              style: Theme.of(context).textTheme.displayLarge,
            ),
            const SizedBox(height: 12),
            Text(
              'See how your knowledge sharing is helping the community grow.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColors.onSurfaceVariant),
            ),
            const SizedBox(height: 32),
            // Impact Grid
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                _buildImpactCard(context, 'Knowledge Shared', '124 hrs', FontAwesomeIcons.bookOpen, AppColors.primary),
                _buildImpactCard(context, 'Lives Impacted', '56', FontAwesomeIcons.heart, AppColors.secondary),
                _buildImpactCard(context, 'Skill Growth', '15%', FontAwesomeIcons.arrowUpRightDots, Colors.green),
                _buildImpactCard(context, 'Endorsements', '28', FontAwesomeIcons.award, Colors.orange),
              ],
            ),
            const SizedBox(height: 32),
            _buildSectionHeader(context, 'Growth Timeline'),
            const SizedBox(height: 16),
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Center(
                child: Text('Impact Chart Placeholder', style: TextStyle(color: AppColors.onSurfaceVariant)),
              ),
            ),
            const SizedBox(height: 32),
            if (milestones.isNotEmpty) ...[
              _buildSectionHeader(context, 'Recent Milestones'),
              const SizedBox(height: 16),
              ...milestones.map((m) => _buildMilestoneItem(
                context,
                m.title,
                m.description,
                _getIconForMilestone(m.type),
              )),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildImpactCard(BuildContext context, String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FaIcon(icon, color: color, size: 24),
          const SizedBox(height: 16),
          Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(label, textAlign: TextAlign.center, style: Theme.of(context).textTheme.labelMedium),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
    );
  }

  Widget _buildMilestoneItem(BuildContext context, String title, String description, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: AppColors.primary.withValues(alpha: 0.1),
            child: FaIcon(icon, color: AppColors.primary, size: 16),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(description, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIconForMilestone(String type) {
    switch (type) {
      case 'recognition':
        return FontAwesomeIcons.crown;
      case 'completion':
        return FontAwesomeIcons.hourglassHalf;
      default:
        return FontAwesomeIcons.award;
    }
  }
}
