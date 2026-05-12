import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../progress/presentation/providers/progress_provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/theme/app_colors.dart';

class UserProgressDashboardScreen extends StatelessWidget {
  const UserProgressDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final progressProvider = Provider.of<ProgressProvider>(context);
    final milestones = progressProvider.milestones;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text('Your Growth', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: progressProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Weekly Activity
                  _buildSectionHeader(context, 'Weekly Activity'),
                  const SizedBox(height: 16),
                  Container(
                    height: 200,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: AppColors.outlineVariant),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        _buildBar('M', 0.4),
                        _buildBar('T', 0.8),
                        _buildBar('W', 0.6),
                        _buildBar('T', 0.9),
                        _buildBar('F', 0.3),
                        _buildBar('S', 0.5),
                        _buildBar('S', 0.2),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  
                  // Skill Milestones
                  if (milestones.isNotEmpty) ...[
                    _buildSectionHeader(context, 'Skill Milestones'),
                    const SizedBox(height: 16),
                    ...milestones.map((m) => Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: _buildMilestoneCard(
                        context,
                        m.title,
                        m.description,
                        0.75, // Default progress for mock
                        _getIconForSkill(m.title),
                        _getColorForSkill(m.title),
                      ),
                    )),
                  ],
                  
                  const SizedBox(height: 32),
                  
                  // Recent Achievements
                  _buildSectionHeader(context, 'Recent Badges'),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 100,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _buildBadge('Fast Learner', FontAwesomeIcons.bolt, Colors.amber),
                        const SizedBox(width: 16),
                        _buildBadge('Perfect Session', FontAwesomeIcons.star, Colors.blue),
                        const SizedBox(width: 16),
                        _buildBadge('Community Pillar', FontAwesomeIcons.heart, Colors.red),
                        const SizedBox(width: 16),
                        _buildBadge('Skill Seeker', FontAwesomeIcons.magnifyingGlass, Colors.teal),
                      ],
                    ),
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

  Widget _buildBar(String day, double heightFactor) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 24,
          height: 120 * heightFactor,
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: heightFactor > 0.5 ? 1.0 : 0.3),
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        const SizedBox(height: 8),
        Text(day, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
      ],
    );
  }

  Widget _buildMilestoneCard(BuildContext context, String title, String level, double progress, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: color.withValues(alpha: 0.1), shape: BoxShape.circle),
                child: FaIcon(icon, color: color, size: 20),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Text(level, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.onSurfaceVariant)),
                  ],
                ),
              ),
              Text('${(progress * 100).toInt()}%', style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary)),
            ],
          ),
          const SizedBox(height: 20),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: AppColors.outlineVariant.withValues(alpha: 0.5),
            valueColor: AlwaysStoppedAnimation<Color>(color),
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
        ],
      ),
    );
  }

  Widget _buildBadge(String label, IconData icon, Color color) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            shape: BoxShape.circle,
            border: Border.all(color: color.withValues(alpha: 0.3)),
          ),
          child: Center(child: FaIcon(icon, color: color, size: 24)),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
      ],
    );
  }

  IconData _getIconForSkill(String skill) {
    if (skill.contains('Flutter')) return FontAwesomeIcons.mobileScreenButton;
    if (skill.contains('Design')) return FontAwesomeIcons.palette;
    if (skill.contains('Speaking')) return FontAwesomeIcons.microphone;
    return FontAwesomeIcons.book;
  }

  Color _getColorForSkill(String skill) {
    if (skill.contains('Flutter')) return AppColors.primary;
    if (skill.contains('Design')) return AppColors.secondary;
    if (skill.contains('Speaking')) return Colors.purple;
    return AppColors.tertiary;
  }
}
