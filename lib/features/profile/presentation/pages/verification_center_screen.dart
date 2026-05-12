import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/profile_provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';

class VerificationCenterScreen extends StatelessWidget {
  const VerificationCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final profileProvider = Provider.of<ProfileProvider>(context);
    final profile = profileProvider.profile;

    if (profileProvider.isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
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
        title: Text(
          'Verification Center',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Increase your trust score and visibility by verifying your identity and expertise.',
              style: TextStyle(color: AppColors.onSurfaceVariant),
            ),
            const SizedBox(height: 32),
            
            _buildVerificationCard(
              context,
              title: 'Identity Verification',
              subtitle: 'Ensure you are who you say you are.',
              icon: FontAwesomeIcons.idCard,
              status: (profile?.identityVerified ?? false) ? 'Verified' : 'Incomplete',
              color: AppColors.primary,
              onTap: () => context.push('/verify-identity'),
            ),
            const SizedBox(height: 16),
            _buildVerificationCard(
              context,
              title: 'Expertise Verification',
              subtitle: 'Verify your skills through certificates or portfolios.',
              icon: FontAwesomeIcons.certificate,
              status: (profile?.expertiseVerified ?? false) ? 'Verified' : 'Action Required',
              color: AppColors.secondary,
              onTap: () => context.push('/verify-expertise'),
            ),
            const SizedBox(height: 16),
            _buildVerificationCard(
              context,
              title: 'Community Endorsement',
              subtitle: 'Get vouched for by other verified members.',
              icon: FontAwesomeIcons.userGroup,
              status: (profile?.isVerified ?? false) ? 'Unlocked' : 'Locked',
              color: AppColors.tertiary,
              isLocked: !(profile?.isVerified ?? false),
            ),
            
            const SizedBox(height: 48),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.outlineVariant),
              ),
              child: const Column(
                children: [
                  FaIcon(FontAwesomeIcons.shieldHalved, size: 32, color: AppColors.primary),
                  SizedBox(height: 16),
                  Text(
                    'Why get verified?',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Verified members get 3x more exchange requests and appear higher in search results.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.onSurfaceVariant, height: 1.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVerificationCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required String status,
    required Color color,
    bool isLocked = false,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: isLocked ? null : onTap,
      child: Container(
      padding: const EdgeInsets.all(24),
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
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: FaIcon(icon, color: color, size: 24),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: isLocked ? AppColors.outlineVariant : color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      color: isLocked ? AppColors.onSurfaceVariant : color,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (!isLocked)
            const Icon(Icons.chevron_right, color: AppColors.outline),
        ],
      ),
    ));
  }
}
