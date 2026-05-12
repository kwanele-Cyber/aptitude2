import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../support/presentation/providers/support_provider.dart';
import '../../../../core/theme/app_colors.dart';

class SupportTicketsScreen extends StatelessWidget {
  const SupportTicketsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final supportProvider = Provider.of<SupportProvider>(context);
    final tickets = supportProvider.reports;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text('Support Tickets', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: supportProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : tickets.isEmpty
              ? const Center(child: Text('No support tickets'))
              : ListView(
                  padding: const EdgeInsets.all(24),
                  children: tickets.map((ticket) => _buildTicketItem(
                    context,
                    ticket.reason,
                    ticket.id,
                    ticket.status,
                    ticket.description,
                    'May ${ticket.createdAt.day}, ${ticket.createdAt.year}',
                    ticket.status == 'Resolved' ? Colors.green : AppColors.secondary,
                  )).toList(),
                ),
    );
  }

  Widget _buildTicketItem(
    BuildContext context,
    String category,
    String ticketId,
    String status,
    String snippet,
    String date,
    Color statusColor,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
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
              Text(category, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: statusColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(ticketId, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.onSurfaceVariant)),
          const SizedBox(height: 16),
          Text(
            snippet,
            style: const TextStyle(color: AppColors.onSurface, height: 1.4),
          ),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(date, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.onSurfaceVariant)),
              const Text(
                'View Details',
                style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
