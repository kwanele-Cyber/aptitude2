import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/admin_provider.dart';

class VerificationQueueScreen extends StatefulWidget {
  const VerificationQueueScreen({super.key});

  @override
  State<VerificationQueueScreen> createState() => _VerificationQueueScreenState();
}

class _VerificationQueueScreenState extends State<VerificationQueueScreen> {
  void _handleApproval(String userName, String type, bool approved) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${approved ? 'Approved' : 'Rejected'} $type for $userName'),
        backgroundColor: approved ? AppColors.impactGreen : Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text('Verification Queue', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _buildVerificationItem(
            context,
            'Sarah Jenkins',
            'Identity Verification',
            'Submitted: 1 hour ago',
            'Passport / Government ID',
          ),
          const SizedBox(height: 16),
          _buildVerificationItem(
            context,
            'Michael Chen',
            'Expertise Verification',
            'Submitted: 3 hours ago',
            'Senior Flutter Developer (Certificates attached)',
          ),
          const SizedBox(height: 16),
          _buildVerificationItem(
            context,
            'Emily Rodriguez',
            'Identity Verification',
            'Submitted: 5 hours ago',
            'National ID Card',
          ),
        ],
      ),
    );
  }

  Widget _buildVerificationItem(
    BuildContext context,
    String userName,
    String type,
    String time,
    String details,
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
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                child: Text(userName[0], style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(userName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Text(type, style: const TextStyle(color: AppColors.primary, fontSize: 12, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              Text(time, style: const TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant)),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            details,
            style: const TextStyle(color: AppColors.onSurface, height: 1.5),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => _handleApproval(userName, type, false),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                  ),
                  child: const Text('Reject'),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => _handleApproval(userName, type, true),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.impactGreen,
                  ),
                  child: const Text('Approve'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
