import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';

class AdvancedSearchScreen extends StatefulWidget {
  const AdvancedSearchScreen({super.key});

  @override
  State<AdvancedSearchScreen> createState() => _AdvancedSearchScreenState();
}

class _AdvancedSearchScreenState extends State<AdvancedSearchScreen> {
  double _minRating = 4.0;
  bool _verifiedOnly = true;
  String _selectedAvailability = 'Anytime';
  
  final List<String> _availabilities = ['Anytime', 'Weekends', 'Evenings', 'Morning'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: AppColors.onBackground),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Filters',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        actions: [
          TextButton(
            onPressed: () => setState(() {
              _minRating = 4.0;
              _verifiedOnly = true;
              _selectedAvailability = 'Anytime';
            }),
            child: const Text('Reset'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('Mentor Trust'),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Verified Experts Only', style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: const Text('Only show mentors with a verified trust profile.'),
              value: _verifiedOnly,
              onChanged: (val) => setState(() => _verifiedOnly = val),
              activeThumbColor: AppColors.primary,
              contentPadding: EdgeInsets.zero,
            ),
            const SizedBox(height: 32),
            
            _buildSectionHeader('Minimum Rating'),
            const SizedBox(height: 16),
            Row(
              children: [
                Text('${_minRating.toStringAsFixed(1)} Stars', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                const Spacer(),
                const FaIcon(FontAwesomeIcons.solidStar, color: AppColors.secondary, size: 16),
              ],
            ),
            Slider(
              value: _minRating,
              min: 0,
              max: 5,
              divisions: 10,
              activeColor: AppColors.primary,
              onChanged: (val) => setState(() => _minRating = val),
            ),
            
            const SizedBox(height: 32),
            _buildSectionHeader('Availability'),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: _availabilities.map((a) {
                final isSelected = _selectedAvailability == a;
                return GestureDetector(
                  onTap: () => setState(() => _selectedAvailability = a),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: isSelected ? AppColors.primary : AppColors.outlineVariant),
                    ),
                    child: Text(
                      a,
                      style: TextStyle(
                        color: isSelected ? Colors.white : AppColors.onSurface,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            
            const SizedBox(height: 48),
            ElevatedButton(
              onPressed: () => context.pop(),
              child: const Text('Apply Filters'),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }
}
