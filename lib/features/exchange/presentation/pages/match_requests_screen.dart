import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/match_provider.dart';
import '../../domain/entities/match_entity.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';

class MatchRequestsScreen extends StatelessWidget {
  const MatchRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final matchProvider = Provider.of<MatchProvider>(context);
    final requests = matchProvider.requests;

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
          'Match Requests',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
      ),
      body: matchProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : requests.isEmpty
              ? const Center(child: Text('No match requests yet'))
              : ListView.separated(
                  padding: const EdgeInsets.all(24),
                  itemCount: requests.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    return _buildRequestCard(context, requests[index]);
                  },
                ),
    );
  }

  Widget _buildRequestCard(BuildContext context, MatchEntity match) {
    final matchProvider = Provider.of<MatchProvider>(context, listen: false);

    return Container(
      padding: const EdgeInsets.all(20),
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
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                child: Text(match.targetUserName.isNotEmpty ? match.targetUserName[0] : '?', style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(match.targetUserName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    Text('Verified Mentor', style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
              if (match.status == 'pending')
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.secondary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text('New', style: TextStyle(color: AppColors.secondary, fontSize: 12, fontWeight: FontWeight.bold)),
                ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _buildExchangeItem(context, 'Teaching', 'My Skill', FontAwesomeIcons.chalkboardUser, AppColors.primary),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: FaIcon(FontAwesomeIcons.rightLeft, size: 14, color: AppColors.outlineVariant),
              ),
              _buildExchangeItem(context, 'Learning', match.targetSkillTitle, FontAwesomeIcons.bookOpenReader, AppColors.secondary),
            ],
          ),
          if (match.message != null) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '"${match.message}"',
                style: const TextStyle(fontStyle: FontStyle.italic, fontSize: 13),
              ),
            ),
          ],
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => matchProvider.rejectMatch(match.id),
                  child: const Text('Decline'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () async {
                    await matchProvider.acceptMatch(match.id);
                    if (context.mounted) {
                      context.push('/chat-room/${match.targetUserName}');
                    }
                  },
                  child: const Text('Accept & Chat'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildExchangeItem(BuildContext context, String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.onSurfaceVariant)),
          const SizedBox(height: 4),
          Row(
            children: [
              FaIcon(icon, size: 12, color: color),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  value,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
