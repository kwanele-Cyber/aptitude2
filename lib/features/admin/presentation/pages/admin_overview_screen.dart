import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/admin_provider.dart';

class AdminOverviewScreen extends StatelessWidget {
  const AdminOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final adminProvider = Provider.of<AdminProvider>(context);
    final metrics = adminProvider.metrics;
    final logs = adminProvider.auditLogs;

    // Refresh data on build
    Future.microtask(() {
      if (adminProvider.metrics.isEmpty) adminProvider.loadMetrics();
      adminProvider.loadPendingReports();
      adminProvider.loadAuditLogs();
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text(
          'Admin Console',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      body: adminProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Platform Stats
                  Row(
                    children: [
                      _buildStatCard(
                        context,
                        'Total Users',
                        metrics['totalUsers']?.toString() ?? '0',
                        Icons.people,
                        Colors.blue,
                      ),
                      const SizedBox(width: 16),
                      _buildStatCard(
                        context,
                        'Active Matches',
                        metrics['activeMatches']?.toString() ?? '0',
                        Icons.handshake,
                        Colors.orange,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _buildStatCard(
                        context,
                        'Verified Experts',
                        metrics['verifiedExperts']?.toString() ?? '0',
                        Icons.verified,
                        Colors.teal,
                      ),
                      const SizedBox(width: 16),
                      _buildStatCard(
                        context,
                        'Pending Reports',
                        metrics['pendingReports']?.toString() ?? '0',
                        Icons.warning,
                        Colors.red,
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Data Management
                  const Text(
                    'Platform Management',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  _buildAdminActionTile(
                    context,
                    'Platform Users',
                    'Manage 12,482 total users',
                    Icons.people,
                    Colors.blue,
                    () => context.push('/user-management'),
                  ),
                  const SizedBox(height: 12),
                  _buildAdminActionTile(
                    context,
                    'Exchange Matches',
                    'Monitor 1,205 active matches',
                    Icons.compare_arrows,
                    Colors.orange,
                    () => context.push('/match-management'),
                  ),
                  const SizedBox(height: 12),
                  _buildAdminActionTile(
                    context,
                    'Learning Sessions',
                    'Oversee current peer exchanges',
                    Icons.school,
                    Colors.purple,
                    () => context.push('/session-management'),
                  ),
                  const SizedBox(height: 32),

                  // Safety Actions
                  const Text(
                    'Safety & Moderation',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  _buildAdminActionTile(
                    context,
                    'Verification Queue',
                    '42 users waiting for review',
                    FontAwesomeIcons.idCard,
                    AppColors.primary,
                    () => context.push('/verification-queue'),
                  ),
                  const SizedBox(height: 12),
                  _buildAdminActionTile(
                    context,
                    'Safety Queue',
                    '12 active reports to investigate',
                    FontAwesomeIcons.shieldHalved,
                    Colors.red,
                    () => context.push('/safety-queue'),
                  ),
                  const SizedBox(height: 12),
                  _buildAdminActionTile(
                    context,
                    'Dispute Resolution',
                    '3 ongoing session disputes',
                    FontAwesomeIcons.gavel,
                    Colors.amber,
                    () => context.push('/dispute-resolution'),
                  ),
                  const SizedBox(height: 32),

                  // Recent Activity
                  const Text(
                    'Recent Platform Activity',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  if (logs.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 24),
                      child: Center(
                        child: Text(
                          'No recent activity recorded',
                          style: TextStyle(color: AppColors.onSurfaceVariant),
                        ),
                      ),
                    )
                  else
                    ...logs
                        .take(5)
                        .map(
                          (log) => _buildActivityItem(
                            '${log.action} by ${log.actorId}',
                            _formatTimestamp(log.timestamp),
                          ),
                        ),
                ],
              ),
            ),
    );
  }

  String _formatTimestamp(DateTime dt) {
    final now = DateTime.now();
    final diff = now.difference(dt);
    if (diff.inMinutes < 60) return '${diff.inMinutes} mins ago';
    if (diff.inHours < 24) return '${diff.inHours} hours ago';
    return '${diff.inDays} days ago';
  }

  Widget _buildStatCard(
    BuildContext context,
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.outlineVariant),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 16),
            Text(
              value,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdminActionTile(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: FaIcon(icon, color: color, size: 18),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
        trailing: const Icon(
          Icons.chevron_right,
          color: AppColors.onSurfaceVariant,
        ),
      ),
    );
  }

  Widget _buildActivityItem(String text, String time) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 14))),
          Text(
            time,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
