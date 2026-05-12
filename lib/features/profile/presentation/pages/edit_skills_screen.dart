import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/profile_provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';

class EditSkillsScreen extends StatefulWidget {
  const EditSkillsScreen({super.key});

  @override
  State<EditSkillsScreen> createState() => _EditSkillsScreenState();
}

class _EditSkillsScreenState extends State<EditSkillsScreen> {
  late List<String> _mySkills;
  final List<String> _interests = ['UI/UX Design', 'Backend Development', 'AI/ML'];
  final TextEditingController _skillController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final profile = context.read<ProfileProvider>().profile;
    _mySkills = List<String>.from(profile?.skills ?? ['Flutter', 'Dart', 'Clean Architecture']);
  }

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
        title: Text(
          'My Skills & Interests',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: const Text('Save', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('Skills I can Teach'),
            const SizedBox(height: 12),
            _buildSkillInput(_skillController, 'Add a skill...', (val) {
              if (val.isNotEmpty) setState(() => _mySkills.add(val));
            }),
            const SizedBox(height: 16),
            _buildSkillChips(_mySkills, AppColors.primary),
            const SizedBox(height: 40),

            _buildSectionHeader('Skills I want to Learn'),
            const SizedBox(height: 12),
            _buildSkillInput(TextEditingController(), 'Add an interest...', (val) {
              if (val.isNotEmpty) setState(() => _interests.add(val));
            }),
            const SizedBox(height: 16),
            _buildSkillChips(_interests, AppColors.secondary),

            const SizedBox(height: 40),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.primary.withValues(alpha: 0.1)),
              ),
              child: const Row(
                children: [
                  FaIcon(FontAwesomeIcons.lightbulb, color: AppColors.primary, size: 20),
                  SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      'Keep your skills updated to get better matches!',
                      style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600, fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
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

  Widget _buildSkillInput(TextEditingController controller, String hint, Function(String) onAdd) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          hintText: hint,
          suffixIcon: IconButton(
            icon: const Icon(Icons.add_circle, color: AppColors.primary),
            onPressed: () {
              onAdd(controller.text);
              controller.clear();
            },
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildSkillChips(List<String> items, Color color) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: items.map((item) {
        return Chip(
          label: Text(item),
          backgroundColor: color.withValues(alpha: 0.1),
          labelStyle: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12),
          deleteIcon: Icon(Icons.close, size: 14, color: color),
          onDeleted: () => setState(() => items.remove(item)),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide.none),
        );
      }).toList(),
    );
  }
}
