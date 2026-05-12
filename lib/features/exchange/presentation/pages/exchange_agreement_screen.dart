import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/agreement_provider.dart';
import '../../domain/entities/agreement_entity.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';

class ExchangeAgreementScreen extends StatefulWidget {
  const ExchangeAgreementScreen({super.key});

  @override
  State<ExchangeAgreementScreen> createState() =>
      _ExchangeAgreementScreenState();
}

class _ExchangeAgreementScreenState extends State<ExchangeAgreementScreen> {
  final _formKey = GlobalKey<FormState>();
  final _teachController = TextEditingController();
  final _learnController = TextEditingController();
  final _durationController = TextEditingController();
  final _milestonesController = TextEditingController();

  @override
  void dispose() {
    _teachController.dispose();
    _learnController.dispose();
    _durationController.dispose();
    _milestonesController.dispose();
    super.dispose();
  }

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
          'Agreement Builder',
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Define the terms of your exchange to ensure a clear and mutual understanding.',
                style: TextStyle(color: AppColors.onSurfaceVariant),
              ),
              const SizedBox(height: 32),

              _buildSectionHeader('Exchange Details'),
              const SizedBox(height: 16),
              _buildTextField(
                label: 'What will you teach?',
                hint: 'e.g., Intro to Flutter state management',
                controller: _teachController,
              ),
              const SizedBox(height: 16),
              _buildTextField(
                label: 'What will you learn?',
                hint: 'e.g., Advanced Figma prototyping',
                controller: _learnController,
              ),
              const SizedBox(height: 32),

              _buildSectionHeader('Schedule & Commitment'),
              const SizedBox(height: 16),
              _buildTextField(
                label: 'Estimated Duration',
                hint: 'e.g., 2 hours per week for 3 weeks',
                icon: Icons.calendar_today,
                controller: _durationController,
              ),
              const SizedBox(height: 32),

              _buildSectionHeader('Success Criteria'),
              const SizedBox(height: 16),
              _buildTextField(
                label: 'Milestones',
                hint: 'e.g., Complete 1 mini-project together',
                maxLines: 3,
                controller: _milestonesController,
              ),
              const SizedBox(height: 48),

              Consumer<AgreementProvider>(
                builder: (context, agreementProvider, _) {
                  return ElevatedButton(
                    onPressed: agreementProvider.isLoading
                        ? null
                        : () async {
                            if (_formKey.currentState!.validate()) {
                              final agreement = AgreementEntity(
                                id: DateTime.now().millisecondsSinceEpoch.toString(),
                                matchId: 'm1', // Should come from route extra
                                providerId: 'u1',
                                receiverId: 'u2',
                                skillId: 's1',
                                terms: _milestonesController.text,
                                duration: _durationController.text,
                                frequency: 'Weekly',
                                status: 'pending',
                                createdAt: DateTime.now(),
                              );

                              await agreementProvider.createAgreement(agreement);

                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Agreement Sent for Review'),
                                  ),
                                );
                                context.pop();
                              }
                            }
                          },
                    child: agreementProvider.isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text('Send Agreement'),
                  );
                },
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: AppColors.primary,
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required String hint,
    required TextEditingController controller,
    IconData? icon,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: icon != null ? Icon(icon, size: 20) : null,
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter some text';
            }
            return null;
          },
        ),
      ],
    );
  }
}
