import 'package:flutter/foundation.dart';
import '../../domain/repositories/progress_repository.dart';
import '../../domain/entities/milestone_entity.dart';

class ProgressProvider with ChangeNotifier {
  final IProgressRepository progressRepository;

  ProgressProvider({required this.progressRepository});

  List<MilestoneEntity> _milestones = [];
  List<MilestoneEntity> get milestones => _milestones;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> loadMilestones(String userId) async {
    _isLoading = true;
    notifyListeners();

    final result = await progressRepository.getUserMilestones(userId);
    result.fold(
      (failure) => _milestones = [],
      (ms) => _milestones = ms,
    );

    _isLoading = false;
    notifyListeners();
  }
}
