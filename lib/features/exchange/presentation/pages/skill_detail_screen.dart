import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import 'package:provider/provider.dart';
import '../providers/endorsement_provider.dart';
import '../../domain/entities/skill_entity.dart';
import 'package:intl/intl.dart';

class SkillDetailScreen extends StatelessWidget {
  final SkillEntity skill;

  const SkillDetailScreen({
    super.key,
    required this.skill,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            backgroundColor: AppColors.primary,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: AppColors.primary,
                child: Center(
                  child: FaIcon(
                    _getIconForCategory(skill.category),
                    size: 80,
                    color: Colors.white.withValues(alpha: 0.2),
                  ),
                ),
              ),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => context.pop(),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      skill.category,
                      style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    skill.title,
                    style: Theme.of(context).textTheme.displayLarge,
                  ),
                  const SizedBox(height: 24),
                  // Mentor Info
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 24,
                        backgroundImage: NetworkImage('https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?q=80&w=1974&auto=format&fit=crop'),
                      ),
                      const SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            skill.mentorName,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const Text('Verified Expert'),
                          Row(
                            children: [
                              const Icon(Icons.star, color: Colors.amber, size: 16),
                              const SizedBox(width: 4),
                              const Text('4.9', style: TextStyle(fontWeight: FontWeight.bold)),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: AppColors.impactGreen.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: const Text('+0.3 Trust Boost', style: TextStyle(color: AppColors.impactGreen, fontSize: 10, fontWeight: FontWeight.bold)),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () => context.push('/profile'),
                        child: const Text('View Profile'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  const Divider(),
                  const SizedBox(height: 32),
                  Text(
                    'About this skill',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'In this comprehensive session, we will deep dive into the core principles of the subject. Whether you are a beginner or looking to refine your expertise, this exchange will provide actionable insights and hands-on guidance.',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColors.onSurfaceVariant),
                  ),
                  const SizedBox(height: 24),
                  const Text('• 1-on-1 Personalized Session'),
                  const Text('• Interactive Q&A'),
                  const Text('• Hands-on Project Review'),
                  const SizedBox(height: 32),
                  const Divider(),
                  const SizedBox(height: 32),
                  
                  // Endorsements Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Community Endorsements',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      TextButton.icon(
                        onPressed: () {
                          context.push('/add-endorsement', extra: {
                            'skillId': skill.id,
                            'mentorName': skill.mentorName,
                          });
                        },
                        icon: const Icon(Icons.add, size: 18),
                        label: const Text('Vouch'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Consumer<EndorsementProvider>(
                    builder: (context, provider, child) {
                      final endorsements = provider.getEndorsements('s1'); // Mock skillId
                      if (endorsements.isEmpty) {
                        return const Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 24),
                            child: Text('No endorsements yet. Be the first to vouch!', style: TextStyle(color: AppColors.onSurfaceVariant)),
                          ),
                        );
                      }
                      
                      return ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: endorsements.length,
                        separatorBuilder: (context, index) => const SizedBox(height: 16),
                        itemBuilder: (context, index) {
                          final e = endorsements[index];
                          return Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: AppColors.outlineVariant),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    const Icon(Icons.verified, color: AppColors.impactGreen, size: 16),
                                    const SizedBox(width: 8),
                                    Text(e.voucherName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                    const Spacer(),
                                    Text(DateFormat.yMMMd().format(e.date), style: const TextStyle(color: AppColors.onSurfaceVariant, fontSize: 11)),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(e.comment, style: const TextStyle(fontSize: 13, height: 1.4)),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  ),
                  const SizedBox(height: 120),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, -4)),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => context.push('/chat-room/${skill.mentorName}'),
                child: const Text('Message'),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton(
                onPressed: () => context.push('/schedule', extra: {'mentorName': skill.mentorName}),
                child: const Text('Book Session'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getIconForCategory(String category) {
    switch (category) {
      case 'Design': return FontAwesomeIcons.penNib;
      case 'Coding': return FontAwesomeIcons.code;
      case 'Marketing': return FontAwesomeIcons.bullhorn;
      default: return FontAwesomeIcons.lightbulb;
    }
  }
}
