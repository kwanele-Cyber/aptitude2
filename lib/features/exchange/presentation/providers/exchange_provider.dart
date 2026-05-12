import 'package:flutter/material.dart';
import '../../domain/entities/skill_entity.dart';
import '../../domain/usecases/get_skills_usecase.dart';

class ExchangeProvider extends ChangeNotifier {
  final GetSkillsUseCase getSkillsUseCase;

  ExchangeProvider({required this.getSkillsUseCase});

  List<SkillEntity> _skills = [];
  List<SkillEntity> get skills => _skills;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  String _selectedCategory = 'All';
  String get selectedCategory => _selectedCategory;

  Future<void> loadSkills({String? category, String? query}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await getSkillsUseCase(GetSkillsParams(
      category: category ?? _selectedCategory,
      query: query,
    ));

    result.fold(
      (failure) => _error = failure.message,
      (skillsList) => _skills = skillsList,
    );

    _isLoading = false;
    notifyListeners();
  }

  void selectCategory(String category) {
    _selectedCategory = category;
    loadSkills();
  }
}
