import 'package:flutter/foundation.dart';
import '../../domain/repositories/ai_repository.dart';

class AiProvider with ChangeNotifier {
  final IaiRepository _aiRepository;

  AiProvider({required IaiRepository aiRepository})
      : _aiRepository = aiRepository;

  String? _lastResponse;
  String? get lastResponse => _lastResponse;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  Future<bool> sendMessage(
    String message,
    List<Map<String, String>> conversationHistory,
  ) async {
    _isLoading = true;
    _error = null;
    _lastResponse = null;
    notifyListeners();

    final result = await _aiRepository.sendMessage(
      message: message,
      conversationHistory: conversationHistory,
    );

    bool success = false;
    result.fold(
      (failure) {
        _error = failure.message;
        _lastResponse = null;
        success = false;
      },
      (response) {
        _lastResponse = response.content;
        _error = null;
        success = true;
      },
    );

    _isLoading = false;
    notifyListeners();
    return success;
  }

  void clearResponse() {
    _lastResponse = null;
    _error = null;
    notifyListeners();
  }
}
