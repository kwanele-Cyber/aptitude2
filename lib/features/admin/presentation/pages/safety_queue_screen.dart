import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/admin_provider.dart';

class SafetyQueueScreen extends StatefulWidget {
  const SafetyQueueScreen({super.key});

  @override
  State<SafetyQueueScreen> createState() => _SafetyQueueScreenState();
}

class _SafetyQueueScreenState extends State<SafetyQueueScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<AdminProvider>().loadPendingReports());
  }

  Future<void> _dismissReport(String reportId) async {
    await context.read<AdminProvider>().adminRepository.resolveReport(reportId, 'dismissed');
    await context.read<AdminProvider>().loadPendingReports();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Report dismissed'), backgroundColor: AppColors.impactGreen),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final adminProvider = Provider.of<AdminProvider>(context);
    final reports = adminProvider.pendingReports;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text('Safety Queue', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: reports.isEmpty
          ? ListView(
              padding: const EdgeInsets.all(24),
              children: [
                _buildQueueItem(
                  context,
                  'Inappropriate Behavior',
                  'Reported by Alice Johnson',
                  'Elena Smith was unprofessional during the session and made some questionable remarks about my background.',
                  'High Priority',
                  Colors.red,
                  'rep1',
                ),
                const SizedBox(height: 16),
                _buildQueueItem(
                  context,
                  'Suspicious Account',
                  'Flagged by System',
                  'Account has multiple failed login attempts and is using a VPN known for fraudulent activity.',
                  'Medium Priority',
                  Colors.orange,
                  'rep2',
                ),
                const SizedBox(height: 16),
                _buildQueueItem(
                  context,
                  'Session Quality Dispute',
                  'Reported by Bob Miller',
                  'Learner claims the mentor did not show up for the scheduled call. Mentor claims they were there.',
                  'Low Priority',
                  Colors.blue,
                  'rep3',
                ),
              ],
            )
          : RefreshIndicator(
              onRefresh: () => adminProvider.loadPendingReports(),
              child: ListView(
                padding: const EdgeInsets.all(24),
                children: reports.map((r) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: _buildQueueItem(
                    context,
                    r.reason,
                    'Reported by ${r.reporterId}',
                    r.description,
                    'Medium Priority', // Default for now
                    Colors.orange,
                    r.id,
                  ),
                )).toList(),
              ),
            ),
    );
  }

  Widget _buildQueueItem(
    BuildContext context,
    String title,
    String reporter,
    String description,
    String priority,
    Color priorityColor,
    String reportId,
  ) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: priorityColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  priority,
                  style: TextStyle(color: priorityColor, fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(reporter, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.onSurfaceVariant)),
          const SizedBox(height: 20),
          Text(
            description,
            style: const TextStyle(color: AppColors.onSurface, height: 1.5),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => _dismissReport(reportId),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    side: const BorderSide(color: AppColors.outline),
                  ),
                  child: const Text('Dismiss'),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    context.push('/dispute-case/$reportId', extra: {
                      'reporterName': reporter.replaceAll('Reported by ', ''),
                      'reportedName': 'User',
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: AppColors.primary,
                  ),
                  child: const Text('Investigate'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
