import 'package:firebase_database/firebase_database.dart';
import '../models/report_model.dart';
import '../models/dispute_model.dart';

abstract class SupportRemoteDataSource {
  Future<void> submitReport(ReportModel report);
  Future<void> openDispute(DisputeModel dispute);
  Future<List<ReportModel>> getMyReports(String userId);
  Future<List<DisputeModel>> getMyDisputes(String userId);
}

class SupportRemoteDataSourceImpl implements SupportRemoteDataSource {
  final DatabaseReference _db;

  SupportRemoteDataSourceImpl({DatabaseReference? db})
      : _db = db ?? FirebaseDatabase.instance.ref();

  @override
  Future<void> submitReport(ReportModel report) async {
    final ref = _db.child('reports').push();
    await ref.set(report.toJson());
  }

  @override
  Future<void> openDispute(DisputeModel dispute) async {
    final ref = _db.child('disputes').push();
    await ref.set(dispute.toJson());
  }

  @override
  Future<List<ReportModel>> getMyReports(String userId) async {
    final snapshot = await _db.child('reports').get();
    if (!snapshot.exists || snapshot.value == null) return [];

    final reports = <ReportModel>[];
    final data = Map<String, dynamic>.from(snapshot.value as Map);
    data.forEach((key, value) {
      final report = ReportModel.fromJson(Map<String, dynamic>.from(value as Map), key);
      if (report.reporterId == userId) {
        reports.add(report);
      }
    });
    reports.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return reports;
  }

  @override
  Future<List<DisputeModel>> getMyDisputes(String userId) async {
    final snapshot = await _db.child('disputes').get();
    if (!snapshot.exists || snapshot.value == null) return [];

    final disputes = <DisputeModel>[];
    final data = Map<String, dynamic>.from(snapshot.value as Map);
    data.forEach((key, value) {
      final dispute = DisputeModel.fromJson(Map<String, dynamic>.from(value as Map), key);
      if (dispute.initiatorId == userId) {
        disputes.add(dispute);
      }
    });
    return disputes;
  }
}
