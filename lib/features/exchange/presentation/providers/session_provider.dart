import 'package:flutter/foundation.dart';
import '../../domain/repositories/session_repository.dart';
import '../../domain/entities/session_entity.dart';

class SessionProvider with ChangeNotifier {
  final ISessionRepository sessionRepository;

  SessionProvider({required this.sessionRepository});

  SessionEntity? _activeSession;
  SessionEntity? get activeSession => _activeSession;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> startSession(String matchId) async {
    _isLoading = true;
    notifyListeners();

    final result = await sessionRepository.startSession(matchId);
    result.fold(
      (failure) => _activeSession = null,
      (session) => _activeSession = session,
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<void> endSession(String sessionId) async {
    _isLoading = true;
    notifyListeners();

    final result = await sessionRepository.endSession(sessionId);
    result.fold(
      (failure) => null,
      (session) => _activeSession = session,
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadActiveSession(String userId) async {
    // In a real app, check for any ongoing session.
    // Mocking for now if needed.
  }
}
