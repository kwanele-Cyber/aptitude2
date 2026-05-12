import 'package:firebase_database/firebase_database.dart';

abstract class TrustRemoteDataSource {
  Future<int> getTrustCredits(String userId);
  Future<void> stakeCredits(String userId, String sessionId, int amount);
  Future<void> refundCredits(String userId, String sessionId);
  Future<void> forfeitCredits(String userId, String sessionId);
}

class TrustRemoteDataSourceImpl implements TrustRemoteDataSource {
  final DatabaseReference _db;

  TrustRemoteDataSourceImpl({DatabaseReference? db})
      : _db = db ?? FirebaseDatabase.instance.ref();

  @override
  Future<int> getTrustCredits(String userId) async {
    final snapshot = await _db.child('trustCredits/$userId/credits').get();
    if (!snapshot.exists || snapshot.value == null) return 500;
    return snapshot.value as int;
  }

  @override
  Future<void> stakeCredits(String userId, String sessionId, int amount) async {
    final snapshot = await _db.child('trustCredits/$userId').get();
    if (snapshot.exists && snapshot.value is Map) {
      final data = Map<String, dynamic>.from(snapshot.value as Map);
      final current = (data['credits'] as num?)?.toInt() ?? 500;
      if (current < amount) {
        throw Exception('Insufficient trust credits');
      }
      await _db.child('trustCredits/$userId/credits').set(current - amount);
    }
  }

  @override
  Future<void> refundCredits(String userId, String sessionId) async {
    final snapshot = await _db.child('trustCredits/$userId/credits').get();
    final current = (snapshot.value as num?)?.toInt() ?? 500;
    await _db.child('trustCredits/$userId/credits').set(current + 50);
  }

  @override
  Future<void> forfeitCredits(String userId, String sessionId) async {
    // Credits already deducted in stakeCredits
  }
}
