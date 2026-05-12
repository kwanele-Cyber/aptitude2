import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../admin/presentation/providers/admin_provider.dart';
import '../../../../core/theme/app_colors.dart';

class SafetyQueueScreen extends StatelessWidget {
  const SafetyQueueScreen({super.key});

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
      body: adminProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : reports.isEmpty
              ? const Center(child: Text('No pending reports'))
              : ListView(
                  padding: const EdgeInsets.all(24),
                  children: reports.asMap().entries.map((entry) {
                    final report = entry.value;
                    final priority = entry.key == 0 ? 'High Priority' : entry.key == 1 ? 'Medium Priority' : 'Low Priority';
                    final priorityColor = entry.key == 0 ? Colors.red : entry.key == 1 ? Colors.orange : Colors.blue;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: _buildQueueItem(
                        context,
                        report.reason,
                        'Reported by ${report.reporterId}',
                        report.description,
                        priority,
                        priorityColor,
                      ),
                    );
                  }).toList(),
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
                  onPressed: () {},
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
                  onPressed: () {},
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
