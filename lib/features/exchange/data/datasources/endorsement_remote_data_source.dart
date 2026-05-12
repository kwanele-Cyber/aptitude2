import 'package:firebase_database/firebase_database.dart';
import '../models/endorsement_model.dart';

abstract class EndorsementRemoteDataSource {
  Future<List<EndorsementModel>> getEndorsementsForSkill(String skillId);
  Future<void> vouchForSkill(String skillId, String voucherId, String voucherName, String comment);
}

class EndorsementRemoteDataSourceImpl implements EndorsementRemoteDataSource {
  final DatabaseReference _db;

  EndorsementRemoteDataSourceImpl({DatabaseReference? db})
      : _db = db ?? FirebaseDatabase.instance.ref();

  @override
  Future<List<EndorsementModel>> getEndorsementsForSkill(String skillId) async {
    final snapshot = await _db.child('endorsements/$skillId').get();
    if (!snapshot.exists || snapshot.value == null) return [];

    final endorsements = <EndorsementModel>[];
    final data = Map<String, dynamic>.from(snapshot.value as Map);
    data.forEach((key, value) {
      endorsements.add(
        EndorsementModel.fromJson({
          'id': key,
          ...Map<String, dynamic>.from(value as Map),
        }),
      );
    });
    return endorsements;
  }

  @override
  Future<void> vouchForSkill(
    String skillId, String voucherId, String voucherName, String comment,
  ) async {
    final ref = _db.child('endorsements/$skillId').push();
    await ref.set({
      'skillId': skillId,
      'voucherId': voucherId,
      'voucherName': voucherName,
      'comment': comment,
      'date': DateTime.now().toIso8601String(),
    });
  }
}
