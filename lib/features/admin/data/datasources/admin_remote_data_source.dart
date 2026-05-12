import 'dart:core';

import 'package:firebase_database/firebase_database.dart';
import '../../../support/data/models/report_model.dart';
import '../../../support/data/models/dispute_model.dart';
import '../models/audit_log_model.dart';

abstract class AdminRemoteDataSource {
  Future<List<AuditLogModel>> getAuditLogs();
  Future<List<ReportModel>> getPendingReports();
  Future<List<DisputeModel>> getActiveDisputes();
  Future<void> resolveReport(String reportId, String status);
  Future<void> resolveDispute(String disputeId, String resolution);
  Future<Map<String, dynamic>> getPlatformMetrics();
  Future<List<Map<String, dynamic>>> getUsers();
  Future<List<Map<String, dynamic>>> getAllMatches();
  Future<List<Map<String, dynamic>>> getAllSessions();
  Future<void> updateSkill(String id, Map<String, dynamic> data);
  Future<void> deleteSkill(String id);
  Future<void> updateMatch(String id, Map<String, dynamic> data);
  Future<void> deleteMatch(String id);
  Future<void> updateSession(String id, Map<String, dynamic> data);
  Future<void> deleteSession(String id);
  Future<void> updateUser(String id, Map<String, dynamic> data);
  Future<void> deleteUser(String id);
}

class AdminRemoteDataSourceImpl implements AdminRemoteDataSource {
  final DatabaseReference _db;

  AdminRemoteDataSourceImpl({DatabaseReference? db})
      : _db = db ?? FirebaseDatabase.instance.ref();

  @override
  Future<List<AuditLogModel>> getAuditLogs() async {
    final snapshot = await _db.child('auditLogs').get();
    if (!snapshot.exists || snapshot.value == null) return [];

    final logs = <AuditLogModel>[];
    final data = Map<String, dynamic>.from(snapshot.value as Map);
    data.forEach((key, value) {
      logs.add(AuditLogModel.fromJson(Map<String, dynamic>.from(value as Map), key));
    });
    logs.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return logs;
  }

  @override
  Future<List<ReportModel>> getPendingReports() async {
    final snapshot = await _db.child('reports').get();
    if (!snapshot.exists || snapshot.value == null) return [];

    final reports = <ReportModel>[];
    final data = Map<String, dynamic>.from(snapshot.value as Map);
    data.forEach((key, value) {
      final report = ReportModel.fromJson(Map<String, dynamic>.from(value as Map), key);
      if (report.status == 'pending') {
        reports.add(report);
      }
    });
    return reports;
  }

  @override
  Future<List<DisputeModel>> getActiveDisputes() async {
    final snapshot = await _db.child('disputes').get();
    if (!snapshot.exists || snapshot.value == null) return [];

    final disputes = <DisputeModel>[];
    final data = Map<String, dynamic>.from(snapshot.value as Map);
    data.forEach((key, value) {
      final dispute = DisputeModel.fromJson(Map<String, dynamic>.from(value as Map), key);
      if (dispute.status == 'open' || dispute.status == 'under_review') {
        disputes.add(dispute);
      }
    });
    return disputes;
  }

  @override
  Future<void> resolveReport(String reportId, String status) async {
    await _db.child('reports/$reportId/status').set(status);
  }

  @override
  Future<void> resolveDispute(String disputeId, String resolution) async {
    await _db.child('disputes/$disputeId/status').set('resolved');
    await _db.child('disputes/$disputeId/resolution').set(resolution);
  }

  @override
  Future<Map<String, dynamic>> getPlatformMetrics() async {
    final usersSnapshot = await _db.child('users').get();
    final matchesSnapshot = await _db.child('matches').get();
    final reportsSnapshot = await _db.child('reports').get();

    final totalUsers = usersSnapshot.exists && usersSnapshot.value is Map
        ? (usersSnapshot.value as Map).length
        : 0;
    final activeMatches = matchesSnapshot.exists && matchesSnapshot.value is Map
        ? (matchesSnapshot.value as Map).length
        : 0;

    var pendingReports = 0;
    if (reportsSnapshot.exists && reportsSnapshot.value is Map) {
      final data = Map<String, dynamic>.from(reportsSnapshot.value as Map);
      pendingReports = data.values.where((v) =>
          v is Map && v['status'] == 'pending').length;
    }

    return {
      'totalUsers': totalUsers,
      'activeMatches': activeMatches,
      'verifiedExperts': 0,
      'pendingReports': pendingReports,
    };
  }

  @override
  Future<List<Map<String, dynamic>>> getUsers() async {
    final snapshot = await _db.child('users').get();
    if (!snapshot.exists || snapshot.value == null) return [];

    final users = <Map<String, dynamic>>[];
    final data = Map<String, dynamic>.from(snapshot.value as Map);
    data.forEach((key, value) {
      final userData = value is Map ? Map<String, dynamic>.from(value) : {};
      users.add({
        'id': key,
        'name': userData['name'] ?? 'Unknown',
        'email': userData['email'] ?? '',
        'role': userData['trustLevel'] == 'Verified Expert' ? 'Expert' : 'User',
        'status': 'Active',
        'joinedAt': 'N/A',
      });
    });
    return users;
  }

  @override
  Future<List<Map<String, dynamic>>> getAllMatches() async {
    final snapshot = await _db.child('matches').get();
    if (!snapshot.exists || snapshot.value == null) return [];

    final matches = <Map<String, dynamic>>[];
    final data = Map<String, dynamic>.from(snapshot.value as Map);
    data.forEach((key, value) {
      final matchData = value is Map ? Map<String, dynamic>.from(value) : {};
      matches.add({
        'id': key,
        'requesterId': matchData['matchedSkillId'] ?? '',
        'targetUserId': matchData['targetUserId'] ?? '',
        'targetUserName': matchData['targetUserName'] ?? '',
        'skillTitle': matchData['targetSkillTitle'] ?? '',
        'status': matchData['status'] ?? '',
        'createdAt': matchData['createdAt'] ?? '',
      });
    });
    return matches;
  }

  @override
  Future<List<Map<String, dynamic>>> getAllSessions() async {
    final snapshot = await _db.child('sessions').get();
    if (!snapshot.exists || snapshot.value == null) return [];

    final sessions = <Map<String, dynamic>>[];
    final data = Map<String, dynamic>.from(snapshot.value as Map);
    data.forEach((key, value) {
      final sessionData = value is Map ? Map<String, dynamic>.from(value) : {};
      sessions.add({
        'id': key,
        'mentorId': sessionData['agreementId'] ?? '',
        'mentorName': 'Mentor',
        'learnerId': sessionData['agreementId'] ?? '',
        'learnerName': 'Learner',
        'skill': 'Skill',
        'status': sessionData['status'] ?? '',
        'date': sessionData['startTime'] ?? '',
      });
    });
    return sessions;
  }

  @override
  Future<void> updateSkill(String id, Map<String, dynamic> data) async {
    await _db.child('skills/$id').update(data);
  }

  @override
  Future<void> deleteSkill(String id) async {
    await _db.child('skills/$id').remove();
  }

  @override
  Future<void> updateMatch(String id, Map<String, dynamic> data) async {
    await _db.child('matches/$id').update(data);
  }

  @override
  Future<void> deleteMatch(String id) async {
    await _db.child('matches/$id').remove();
  }

  @override
  Future<void> updateSession(String id, Map<String, dynamic> data) async {
    await _db.child('sessions/$id').update(data);
  }

  @override
  Future<void> deleteSession(String id) async {
    await _db.child('sessions/$id').remove();
  }

  @override
  Future<void> updateUser(String id, Map<String, dynamic> data) async {
    await _db.child('users/$id').update(data);
  }

  @override
  Future<void> deleteUser(String id) async {
    await _db.child('users/$id').remove();
  }
}
