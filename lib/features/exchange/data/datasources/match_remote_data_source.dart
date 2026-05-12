import 'package:firebase_database/firebase_database.dart';
import '../models/match_model.dart';

abstract class MatchRemoteDataSource {
  Future<List<MatchModel>> getDailyMatches(String userId);
  Future<List<MatchModel>> getMatchRequests(String userId);
  Future<void> respondToMatch(String matchId, String status);
  Future<void> requestMatch(String skillId, String targetUserId, String message);
}

class MatchRemoteDataSourceImpl implements MatchRemoteDataSource {
  final DatabaseReference _db;

  MatchRemoteDataSourceImpl({DatabaseReference? db})
      : _db = db ?? FirebaseDatabase.instance.ref();

  @override
  Future<List<MatchModel>> getDailyMatches(String userId) async {
    final snapshot = await _db.child('matches').get();
    if (!snapshot.exists || snapshot.value == null) return [];

    final matches = <MatchModel>[];
    final data = Map<String, dynamic>.from(snapshot.value as Map);
    data.forEach((key, value) {
      matches.add(MatchModel.fromJson(Map<String, dynamic>.from(value as Map), key));
    });
    return matches;
  }

  @override
  Future<List<MatchModel>> getMatchRequests(String userId) async {
    final snapshot = await _db.child('matches').get();
    if (!snapshot.exists || snapshot.value == null) return [];

    final matches = <MatchModel>[];
    final data = Map<String, dynamic>.from(snapshot.value as Map);
    data.forEach((key, value) {
      final match = MatchModel.fromJson(Map<String, dynamic>.from(value as Map), key);
      if (match.targetUserId == userId) {
        matches.add(match);
      }
    });
    return matches;
  }

  @override
  Future<void> respondToMatch(String matchId, String status) async {
    await _db.child('matches/$matchId/status').set(status);
  }

  @override
  Future<void> requestMatch(String skillId, String targetUserId, String message) async {
    final ref = _db.child('matches').push();
    await ref.set({
      'matchedSkillId': skillId,
      'targetUserId': targetUserId,
      'message': message,
      'status': 'pending',
      'createdAt': DateTime.now().toIso8601String(),
    });
  }
}
