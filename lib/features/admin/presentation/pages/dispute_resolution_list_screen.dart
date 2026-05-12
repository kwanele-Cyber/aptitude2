import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import 'package:go_router/go_router.dart';

class DisputeResolutionListScreen extends StatelessWidget {
  const DisputeResolutionListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text('Dispute Resolution', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _buildDisputeItem(
            context,
            'DISP-2024-001',
            'Session No-Show',
            'Reported by Alice Johnson',
            'Pending Review',
            Colors.orange,
            'Alice Johnson',
            'Elena Smith',
          ),
          const SizedBox(height: 16),
          _buildDisputeItem(
            context,
            'DISP-2024-002',
            'Skill Quality Mismatch',
            'Reported by Bob Miller',
            'Investigating',
            Colors.blue,
            'Bob Miller',
            'David Lee',
          ),
          const SizedBox(height: 16),
          _buildDisputeItem(
            context,
            'DISP-2024-003',
            'Payment/Credit Issue',
            'Reported by Charlie Brown',
            'High Priority',
            Colors.red,
            'Charlie Brown',
            'Frank Wright',
          ),
        ],
      ),
    );
  }

  Widget _buildDisputeItem(
    BuildContext context,
    String id,
    String type,
    String reporter,
    String status,
    Color statusColor,
    String reporterName,
    String reportedName,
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
              Text(id, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.onSurfaceVariant)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  status,
                  style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(type, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 4),
          Text(reporter, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => context.push(
                '/dispute-case/$id',
                extra: {
                  'reporterName': reporterName,
                  'reportedName': reportedName,
                },
              ),
              child: const Text('Review Case'),
            ),
          ),
        ],
      ),
    );
  }
}
