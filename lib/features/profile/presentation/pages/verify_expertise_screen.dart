import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../../../core/services/file_upload_service.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../providers/profile_provider.dart';

class VerifyExpertiseScreen extends StatefulWidget {
  const VerifyExpertiseScreen({super.key});

  @override
  State<VerifyExpertiseScreen> createState() => _VerifyExpertiseScreenState();
}

class _VerifyExpertiseScreenState extends State<VerifyExpertiseScreen> {
  final FileUploadService _uploadService = FileUploadService();
  String _selectedSkill = 'Flutter Development';
  final Map<String, String?> _uploads = {
    'certification': null,
    'portfolio': null,
    'reference': null,
  };
  bool _isSubmitting = false;

  Future<void> _pickFor(String type) async {
    final base64 =
        await _uploadService.pickAndConvertToBase64(source: ImageSource.gallery);
    if (base64 != null && mounted) {
      setState(() => _uploads[type] = base64);
    }
  }

  Future<void> _submitForReview() async {
    final hasAny = _uploads.values.any((v) => v != null);
    if (!hasAny) return;

    setState(() => _isSubmitting = true);

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final profileProvider = Provider.of<ProfileProvider>(context, listen: false);
    final userId = authProvider.user?.id;
    if (userId == null) return;

    for (final entry in _uploads.entries) {
      if (entry.value == null) continue;
      final error = await profileProvider.uploadExpertiseDocument(
        userId,
        _selectedSkill,
        entry.key,
        entry.value!,
      );
      if (error != null && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${entry.key} upload failed: $error')),
        );
        setState(() => _isSubmitting = false);
        return;
      }
    }

    if (mounted) {
      setState(() => _isSubmitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Verification materials submitted!')),
      );
      context.go('/verification-status');
    }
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
        title: const Text('Verify Expertise',
            style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const LinearProgressIndicator(
              value: 1.0,
              backgroundColor: AppColors.outlineVariant,
              valueColor:
                  AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
            const SizedBox(height: 32),
            const Text(
              'Proof of Skills',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'Upload certificates, portfolios, or links to your work to verify your expertise.',
              style:
                  TextStyle(color: AppColors.onSurfaceVariant, height: 1.5),
            ),
            const SizedBox(height: 48),

            // Skill Select
            const Text('Select Skill to Verify',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.outlineVariant),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  isExpanded: true,
                  value: _selectedSkill,
                  items: ['Flutter Development', 'UI/UX Design', 'Public Speaking']
                      .map((s) =>
                          DropdownMenuItem(value: s, child: Text(s)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _selectedSkill = v);
                  },
                ),
              ),
            ),
            const SizedBox(height: 32),

            // Upload Options
            _buildUploadOption(
              context,
              'Certification / Degree',
              FontAwesomeIcons.fileContract,
              'certification',
            ),
            const SizedBox(height: 16),
            _buildUploadOption(
              context,
              'Portfolio Link (GitHub, Behance)',
              FontAwesomeIcons.link,
              'portfolio',
            ),
            const SizedBox(height: 16),
            _buildUploadOption(
              context,
              'Professional Reference',
              FontAwesomeIcons.userCheck,
              'reference',
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed:
                    _uploads.values.any((v) => v != null) && !_isSubmitting
                        ? _submitForReview
                        : null,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                ),
                child: _isSubmitting
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.white),
                      )
                    : const Text('Submit for Review',
                        style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUploadOption(
      BuildContext context, String label, IconData icon, String type) {
    final isUploaded = _uploads[type] != null;
    return GestureDetector(
      onTap: () => _pickFor(type),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isUploaded ? AppColors.primary : AppColors.outlineVariant,
          ),
        ),
        child: Row(
          children: [
            FaIcon(icon,
                color: isUploaded ? AppColors.primary : AppColors.secondary,
                size: 20),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                isUploaded ? '$label — uploaded' : label,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isUploaded ? AppColors.primary : null,
                ),
              ),
            ),
            Icon(
              isUploaded ? Icons.check_circle : Icons.add_circle_outline,
              color: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }
}
