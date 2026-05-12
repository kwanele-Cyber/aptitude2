import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';

void _showInfoDialog(BuildContext context, String title, String content) {
  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      content: Text(content, style: const TextStyle(height: 1.5)),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text('Got it'),
        ),
      ],
    ),
  );
}

class SafetyHubScreen extends StatelessWidget {
  const SafetyHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
          'Safety & Support',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.secondary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Row(
                children: [
                  FaIcon(FontAwesomeIcons.shieldHeart, color: AppColors.secondary, size: 32),
                  SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Your safety is our priority',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Learn how we keep the community safe.',
                          style: TextStyle(color: AppColors.onSurfaceVariant, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            _buildSectionHeader('Safety Resources'),
            const SizedBox(height: 16),
            _buildResourceItem(context, 'Community Guidelines', FontAwesomeIcons.fileContract),
            _buildResourceItem(context, 'How Verification Works', FontAwesomeIcons.circleCheck),
            _buildResourceItem(context, 'Reporting a User', FontAwesomeIcons.flag),
            _buildResourceItem(context, 'Safe Exchange Tips', FontAwesomeIcons.lightbulb),
            
            const SizedBox(height: 40),
            _buildSectionHeader('Help & Support'),
            const SizedBox(height: 16),
            _buildResourceItem(context, 'Frequently Asked Questions', FontAwesomeIcons.circleQuestion),
            _buildResourceItem(context, 'Contact Support', FontAwesomeIcons.headset),
            _buildResourceItem(context, 'Give Feedback', FontAwesomeIcons.commentDots),
            
            const SizedBox(height: 40),
            Center(
              child: Text(
                'Version 1.0.0',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }

  Widget _buildResourceItem(BuildContext context, String title, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: ListTile(
        leading: FaIcon(icon, size: 18, color: AppColors.primary),
        title: Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
        trailing: const Icon(Icons.chevron_right, size: 20, color: AppColors.outline),
        onTap: () {
          switch (title) {
            case 'Community Guidelines':
              _showInfoDialog(context, title, 'Aptitude is built on mutual respect, knowledge sharing, and trust. All members are expected to:\n\n• Be respectful and professional\n• Honor scheduled sessions\n• Provide honest feedback\n• Protect personal information\n• Report any violations promptly');
              break;
            case 'How Verification Works':
              context.push('/verification');
              break;
            case 'Reporting a User':
              context.push('/report-issue');
              break;
            case 'Safe Exchange Tips':
              _showInfoDialog(context, title, 'Tips for a safe knowledge exchange:\n\n• Meet in public spaces for in-person sessions\n• Use the in-app messaging system\n• Verify credentials before sharing sensitive info\n• Trust your instincts — report anything suspicious\n• Keep records of your exchanges');
              break;
            case 'Frequently Asked Questions':
              _showInfoDialog(context, title, 'Common questions:\n\nQ: How are matches made?\nA: Our AI matches you based on skills, interests, and location.\n\nQ: How does trust scoring work?\nA: Trust is earned through completed sessions, positive reviews, and verified expertise.\n\nQ: Can I cancel a session?\nA: Yes, but please provide at least 24 hours notice.');
              break;
            case 'Contact Support':
              context.push('/support-tickets');
              break;
            case 'Give Feedback':
              _showInfoDialog(context, title, 'We value your feedback! Send your thoughts, suggestions, or concerns to feedback@aptitude.app\n\nWe typically respond within 24 hours.');
              break;
          }
        },
      )
    );
  }
}
