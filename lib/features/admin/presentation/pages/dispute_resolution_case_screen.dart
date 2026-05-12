import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';

class DisputeResolutionCaseScreen extends StatefulWidget {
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
  State<DisputeResolutionCaseScreen> createState() =>
      _DisputeResolutionCaseScreenState();
}

class _DisputeResolutionCaseScreenState
    extends State<DisputeResolutionCaseScreen> {
  final _resolutionController = TextEditingController();

  @override
  void dispose() {
    _resolutionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text(
          'Case ${widget.caseId}',
          style: const TextStyle(fontWeight: FontWeight.bold),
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
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.outlineVariant),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Dispute Summary',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const SizedBox(height: 16),
                  _buildDetailRow('Reporter', widget.reporterName),
                  _buildDetailRow('Reported', widget.reportedName),
                  _buildDetailRow('Type', 'Session No-Show'),
                  _buildDetailRow('Date', 'May 12, 2026'),
                ],
              ),
            ),
            const SizedBox(height: 32),
            const Text(
              'Case Evidence',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 16),
            _buildEvidenceCard(
              'Chat Logs',
              'View conversation history between parties',
            ),
            const SizedBox(height: 12),
            _buildEvidenceCard(
              'Session Metadata',
              'System logs for connection time and duration',
            ),
            const SizedBox(height: 32),
            const Text(
              'Final Resolution',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _resolutionController,
              maxLines: 4,
              decoration: const InputDecoration(
                hintText: 'Describe the final resolution and actions taken...',
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: const Text('Reject Case'),
                          content: const Text(
                            'Are you sure you want to reject this case?',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(ctx),
                              child: const Text('Cancel'),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pop(ctx);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Case rejected'),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                                context.pop();
                              },
                              child: const Text(
                                'Reject',
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                    child: const Text('Reject Case'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      final resolution = _resolutionController.text.trim();
                      if (resolution.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Please describe the resolution first',
                            ),
                          ),
                        );
                        return;
                      }
                      showDialog(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: const Text('Resolve Case'),
                          content: Text(
                            'Mark case as resolved with this resolution?\n\n"$resolution"',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(ctx),
                              child: const Text('Cancel'),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pop(ctx);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Case resolved successfully'),
                                    backgroundColor: AppColors.impactGreen,
                                  ),
                                );
                                context.pop();
                              },
                              child: const Text(
                                'Resolve',
                                style: TextStyle(color: AppColors.impactGreen),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                    child: const Text('Resolve Case'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(color: AppColors.onSurfaceVariant),
          ),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildEvidenceCard(String title, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
        trailing: const Icon(Icons.open_in_new, size: 20),
        onTap: () {
          showDialog(
            context: context,
            builder: (ctx) => AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              content: Text(
                '$subtitle.\n\nFull details are available for review in the admin panel.',
                style: const TextStyle(height: 1.5),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Close'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
