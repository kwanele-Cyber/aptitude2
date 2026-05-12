import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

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
          'Settings',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _buildSectionHeader('Account'),
          const SizedBox(height: 16),
          _buildSettingsItem(context, 'Edit Profile', FontAwesomeIcons.userPen, () => context.push('/edit-skills')),
          _buildSettingsItem(context, 'Verification Status', FontAwesomeIcons.circleCheck, () => context.push('/verification')),
          _buildSettingsItem(context, 'Privacy & Visibility', FontAwesomeIcons.eyeSlash, () {}),
          
          const SizedBox(height: 32),
          _buildSectionHeader('App Settings'),
          const SizedBox(height: 16),
          _buildSettingsItem(context, 'Notifications', FontAwesomeIcons.bell, () => context.push('/notifications')),
          _buildSettingsItem(context, 'Appearance', FontAwesomeIcons.palette, () {}),
          _buildSettingsItem(context, 'Language', FontAwesomeIcons.globe, () {}),
          
          const SizedBox(height: 32),
          _buildSectionHeader('Support & Legal'),
          const SizedBox(height: 16),
          _buildSettingsItem(context, 'Help Center', FontAwesomeIcons.circleQuestion, () => context.push('/safety')),
          _buildSettingsItem(context, 'Terms of Service', FontAwesomeIcons.fileLines, () {}),
          _buildSettingsItem(context, 'Privacy Policy', FontAwesomeIcons.lock, () {}),
          
          const SizedBox(height: 48),
          ElevatedButton(
            onPressed: () => context.go('/login'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.withValues(alpha: 0.1),
              foregroundColor: Colors.red,
              elevation: 0,
              minimumSize: const Size(double.infinity, 64),
            ),
            child: const Text('Log Out', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.onSurfaceVariant, letterSpacing: 1.2),
    );
  }

  Widget _buildSettingsItem(BuildContext context, String title, IconData icon, VoidCallback onTap) {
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
        onTap: onTap,
      ),
    );
  }
}
