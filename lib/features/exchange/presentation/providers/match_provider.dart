import 'package:flutter/foundation.dart';
import '../../domain/repositories/match_repository.dart';
import '../../../ai/domain/repositories/ai_repository.dart';
import '../../domain/entities/match_entity.dart';

class MatchProvider with ChangeNotifier {
  final IMatchRepository matchRepository;
  final IaiRepository? aiRepository;

  MatchProvider({
    required this.matchRepository,
    this.aiRepository,
  });

  List<MatchEntity> _requests = [];
  List<MatchEntity> get requests => _requests;

  List<MatchEntity> _dailyMatches = [];
  List<MatchEntity> get dailyMatches => _dailyMatches;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isGeneratingReasons = false;
  bool get isGeneratingReasons => _isGeneratingReasons;

  final Map<String, String> _matchReasons = {};
  Map<String, String> get matchReasons => _matchReasons;

  Future<void> loadDailyMatches(String userId) async {
    _isLoading = true;
    notifyListeners();

    final result = await matchRepository.getDailyMatches(userId);
    result.fold(
      (failure) => _dailyMatches = [],
      (matches) => _dailyMatches = matches,
    );

    _isLoading = false;
    notifyListeners();

    if (_dailyMatches.isNotEmpty) {
      _useFallbackReasons();
    }
  }

  Future<void> generateMatchReasons({
    required String userName,
    required List<String> userSkills,
  }) async {
    if (_dailyMatches.isEmpty || aiRepository == null) return;

    _isGeneratingReasons = true;
    notifyListeners();

    try {
      final matchesDesc = _dailyMatches.asMap().entries.map((e) {
        final m = e.value;
        return '${e.key + 1}. ${m.targetUserName} - ${m.targetSkillTitle} (compatibility: ${m.score}%)';
      }).join('\n');

      final prompt =
          'I am $userName with skills in ${userSkills.join(", ")}. '
          'Here are my daily match suggestions:\n$matchesDesc\n\n'
          'For each person, write ONE short personalized reason why we would be a good match. '
          'Keep each reason under 15 words. Format as:\n'
          '1. reason\n2. reason\n...';

      final result = await aiRepository!.sendMessage(
        message: prompt,
        conversationHistory: [],
      );

      result.fold(
        (_) => _useFallbackReasons(),
        (response) => _parseReasons(response.content),
      );
    } catch (_) {
      _useFallbackReasons();
    }

    _isGeneratingReasons = false;
    notifyListeners();
  }

  void _parseReasons(String text) {
    final lines = text.split('\n').where((l) => l.trim().isNotEmpty).toList();
    _matchReasons.clear();
    for (int i = 0; i < _dailyMatches.length && i < lines.length; i++) {
      final line = lines[i].replaceFirst(RegExp(r'^\d+\.\s*'), '').trim();
      if (line.isNotEmpty) {
        _matchReasons[_dailyMatches[i].id] = line;
      }
    }
    if (_matchReasons.length < _dailyMatches.length) {
      _fillMissingReasons();
    }
  }

  void _useFallbackReasons() {
    _matchReasons.clear();
    _fillMissingReasons();
  }

  void _fillMissingReasons() {
    for (final match in _dailyMatches) {
      _matchReasons.putIfAbsent(match.id, () => '${match.score}% Skill Alignment');
    }
  }

  Future<void> loadRequests(String userId) async {
    _isLoading = true;
    notifyListeners();

    final result = await matchRepository.getMatchRequests(userId);
    result.fold(
      (failure) => _requests = [],
      (matches) => _requests = matches,
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<void> acceptMatch(String matchId) async {
    final result = await matchRepository.respondToMatch(matchId, 'accepted');
    result.fold(
      (failure) => null,
      (_) => _requests.removeWhere((m) => m.id == matchId),
    );
    notifyListeners();
  }

  Future<void> rejectMatch(String matchId) async {
    final result = await matchRepository.respondToMatch(matchId, 'rejected');
    result.fold(
      (failure) => null,
      (_) => _requests.removeWhere((m) => m.id == matchId),
    );
    notifyListeners();
  }
}
