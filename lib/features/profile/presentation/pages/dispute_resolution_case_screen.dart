import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';

class DisputeResolutionCaseScreen extends StatelessWidget {
  final String caseId;
  final String reporterName;
  final String reportedName;

  const DisputeResolutionCaseScreen({
    super.key,
    required this.caseId,
    required this.reporterName,
    required this.reportedName,
  });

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
        title: Text('Case $caseId', style: const TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16, top: 12, bottom: 12),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.orange.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: Text(
                'ACTIVE',
                style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Parties Involved
            const Text('Parties Involved', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 16),
            Row(
              children: [
                _buildPartyInfo(context, 'Reporter', reporterName, AppColors.primary),
                const SizedBox(width: 24),
                const FaIcon(FontAwesomeIcons.arrowsLeftRight, color: AppColors.onSurfaceVariant, size: 16),
                const SizedBox(width: 24),
                _buildPartyInfo(context, 'Reported', reportedName, AppColors.secondary),
              ],
            ),
            const SizedBox(height: 32),
            
            // Dispute Details
            const Text('Dispute Details', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.outlineVariant),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildDetailRow('Category', 'Session Quality / No-Show'),
                  const Divider(height: 32),
                  _buildDetailRow('Session Date', 'May 10, 2026'),
                  const Divider(height: 32),
                  _buildDetailRow('Skill Exchanged', 'Flutter App Architecture'),
                  const Divider(height: 32),
                  const Text('Description', style: TextStyle(color: AppColors.onSurfaceVariant, fontSize: 12)),
                  const SizedBox(height: 8),
                  const Text(
                    'The reporter claims that the reported user did not show up for the scheduled session despite confirming 2 hours prior. The reported user has not yet responded to the automated inquiry.',
                    style: TextStyle(height: 1.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            
            // Evidence / Chat Snippets
            const Text('Relevant Chat Snippets', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 16),
            _buildChatSnippet('9:00 AM', reporterName, 'Are we still on for our 10:30 session?'),
            _buildChatSnippet('9:05 AM', reportedName, 'Yes, absolutely! See you there.'),
            _buildChatSnippet('10:45 AM', reporterName, 'I\'ve been in the call for 15 minutes. Is everything okay?'),
            
            const SizedBox(height: 48),
            
            // Admin Actions
            const Text('Take Action', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      side: const BorderSide(color: AppColors.primary),
                    ),
                    child: const Text('Contact Both'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      backgroundColor: AppColors.primary,
                    ),
                    child: const Text('Resolve Case'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(foregroundColor: Colors.red),
                child: const Text('Flag for High-Level Review'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPartyInfo(BuildContext context, String label, String name, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.onSurfaceVariant)),
        const SizedBox(height: 4),
        Row(
          children: [
            CircleAvatar(
              radius: 12,
              backgroundColor: color.withValues(alpha: 0.1),
              child: Text(name[0], style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: color)),
            ),
            const SizedBox(width: 8),
            Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: AppColors.onSurfaceVariant)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildChatSnippet(String time, String sender, String message) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(sender, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              Text(time, style: const TextStyle(color: AppColors.onSurfaceVariant, fontSize: 10)),
            ],
          ),
          const SizedBox(height: 4),
          Text(message, style: const TextStyle(fontSize: 13)),
        ],
      ),
    );
  }
}
