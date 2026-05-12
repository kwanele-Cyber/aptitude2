import 'package:flutter/material.dart';
import '../../domain/entities/endorsement_entity.dart';
import '../../domain/usecases/vouch_for_skill.dart';
import '../../domain/repositories/endorsement_repository.dart';

class EndorsementProvider extends ChangeNotifier {
  final IEndorsementRepository repository;
  final VouchForSkill vouchUseCase;

  EndorsementProvider({
    required this.repository,
    required this.vouchUseCase,
  });

  final Map<String, List<EndorsementEntity>> _skillEndorsements = {};
  
  List<EndorsementEntity> getEndorsements(String skillId) => _skillEndorsements[skillId] ?? [];

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> loadEndorsements(String skillId) async {
    _isLoading = true;
    notifyListeners();

    final result = await repository.getEndorsementsForSkill(skillId);
    result.fold(
      (failure) => null,
      (list) => _skillEndorsements[skillId] = list,
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<void> vouch({
    required String skillId,
    required String voucherId,
    required String comment,
  }) async {
    final result = await vouchUseCase(
      skillId: skillId,
      voucherId: voucherId,
      comment: comment,
    );
    
    result.fold(
      (failure) => null,
      (_) => loadEndorsements(skillId),
    );
  }
}
