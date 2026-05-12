import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../trust/presentation/providers/review_provider.dart';
import '../../../trust/domain/entities/review_entity.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';

class RatingScreen extends StatefulWidget {
  const RatingScreen({super.key});

  @override
  State<RatingScreen> createState() => _RatingScreenState();
}

class _RatingScreenState extends State<RatingScreen> {
  int _rating = 0;
  final _commentController = TextEditingController();

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            children: [
              const SizedBox(height: 40),
              const FaIcon(FontAwesomeIcons.circleCheck, size: 80, color: AppColors.primary),
              const SizedBox(height: 32),
              const Text(
                'Exchange Complete!',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text(
                'How was your session with Marcus?',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.onSurfaceVariant, fontSize: 16),
              ),
              const SizedBox(height: 48),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return IconButton(
                    icon: FaIcon(
                      index < _rating ? FontAwesomeIcons.solidStar : FontAwesomeIcons.star,
                      color: AppColors.secondary,
                      size: 40,
                    ),
                    onPressed: () => setState(() => _rating = index + 1),
                  );
                }),
              ),
              const SizedBox(height: 48),
              TextField(
                controller: _commentController,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: 'Share your experience (optional)',
                  fillColor: Colors.white,
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const Spacer(),
              Consumer<ReviewProvider>(
                builder: (context, reviewProvider, _) {
                  return ElevatedButton(
                    onPressed: (_rating > 0 && !reviewProvider.isLoading)
                        ? () async {
                            final review = ReviewEntity(
                              id: DateTime.now().millisecondsSinceEpoch.toString(),
                              reviewerId: 'u1',
                              reviewerName: 'Current User',
                              revieweeId: 'u2', // Should come from route extra
                              skillId: 's1',
                              rating: _rating.toDouble(),
                              comment: _commentController.text,
                              createdAt: DateTime.now(),
                            );

                            await reviewProvider.submitReview(review);

                            if (context.mounted) {
                              context.go('/home');
                            }
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 64),
                    ),
                    child: reviewProvider.isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text('Submit Feedback'),
                  );
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
