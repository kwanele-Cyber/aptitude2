import 'package:firebase_database/firebase_database.dart';
import '../models/progress_model.dart';
import '../models/milestone_model.dart';

abstract class ProgressRemoteDataSource {
  Future<List<ProgressModel>> getUserProgress(String userId);
  Future<List<MilestoneModel>> getUserMilestones(String userId);
  Future<void> updateProgress(ProgressModel progress);
  Future<void> addMilestone(MilestoneModel milestone);
}

class ProgressRemoteDataSourceImpl implements ProgressRemoteDataSource {
  final DatabaseReference _db;

  ProgressRemoteDataSourceImpl({DatabaseReference? db})
      : _db = db ?? FirebaseDatabase.instance.ref();

  @override
  Future<List<ProgressModel>> getUserProgress(String userId) async {
    final snapshot = await _db.child('progress/$userId').get();
    if (!snapshot.exists || snapshot.value == null) return [];

    final list = <ProgressModel>[];
    final data = Map<String, dynamic>.from(snapshot.value as Map);
    data.forEach((key, value) {
      list.add(ProgressModel.fromJson(Map<String, dynamic>.from(value as Map), key));
    });
    return list;
  }

  @override
  Future<List<MilestoneModel>> getUserMilestones(String userId) async {
    final snapshot = await _db.child('milestones/$userId').get();
    if (!snapshot.exists || snapshot.value == null) return [];

    final list = <MilestoneModel>[];
    final data = Map<String, dynamic>.from(snapshot.value as Map);
    data.forEach((key, value) {
      list.add(MilestoneModel.fromJson(Map<String, dynamic>.from(value as Map), key));
    });
    return list;
  }

  @override
  Future<void> updateProgress(ProgressModel progress) async {
    await _db.child('progress/${progress.userId}/${progress.id}').update(progress.toJson());
  }

  @override
  Future<void> addMilestone(MilestoneModel milestone) async {
    final ref = _db.child('milestones/${milestone.userId}').push();
    await ref.set(milestone.toJson());
  }
}
