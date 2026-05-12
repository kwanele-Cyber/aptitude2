import 'package:flutter/foundation.dart';
import '../../domain/repositories/admin_repository.dart';
import '../../../support/domain/entities/report_entity.dart';
import '../../../admin/domain/entities/audit_log_entity.dart';

class AdminProvider with ChangeNotifier {
  final IAdminRepository adminRepository;

  AdminProvider({required this.adminRepository});

  Map<String, dynamic> _metrics = {};
  Map<String, dynamic> get metrics => _metrics;

  List<ReportEntity> _pendingReports = [];
  List<ReportEntity> get pendingReports => _pendingReports;

  List<AuditLogEntity> _auditLogs = [];
  List<AuditLogEntity> get auditLogs => _auditLogs;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> loadMetrics() async {
    _isLoading = true;
    notifyListeners();

    final result = await adminRepository.getPlatformMetrics();
    result.fold(
      (failure) => _metrics = {},
      (metrics) => _metrics = metrics,
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadPendingReports() async {
    _isLoading = true;
    notifyListeners();

    final result = await adminRepository.getPendingReports();
    result.fold(
      (failure) => _pendingReports = [],
      (reports) => _pendingReports = reports,
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadAuditLogs() async {
    _isLoading = true;
    notifyListeners();

    final result = await adminRepository.getAuditLogs();
    result.fold(
      (failure) => _auditLogs = [],
      (logs) => _auditLogs = logs,
    );

    _isLoading = false;
    notifyListeners();
  }

  List<Map<String, dynamic>> _users = [];
  List<Map<String, dynamic>> get users => _users;

  List<Map<String, dynamic>> _matches = [];
  List<Map<String, dynamic>> get matches => _matches;

  List<Map<String, dynamic>> _sessions = [];
  List<Map<String, dynamic>> get sessions => _sessions;

  Future<void> loadUsers() async {
    _isLoading = true;
    notifyListeners();

    final result = await adminRepository.getUsers();
    result.fold(
      (failure) => _users = [],
      (users) => _users = users,
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadMatches() async {
    _isLoading = true;
    notifyListeners();

    final result = await adminRepository.getAllMatches();
    result.fold(
      (failure) => _matches = [],
      (matches) => _matches = matches,
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadSessions() async {
    _isLoading = true;
    notifyListeners();

    final result = await adminRepository.getAllSessions();
    result.fold(
      (failure) => _sessions = [],
      (sessions) => _sessions = sessions,
    );

    _isLoading = false;
    notifyListeners();
  }

  // CRUD
  Future<void> updateSkill(String id, Map<String, dynamic> data) async {
    await adminRepository.updateSkill(id, data);
    loadMetrics(); // Refresh
  }

  Future<void> deleteSkill(String id) async {
    await adminRepository.deleteSkill(id);
    loadMetrics();
  }

  Future<void> updateMatch(String id, Map<String, dynamic> data) async {
    await adminRepository.updateMatch(id, data);
    loadMatches();
  }

  Future<void> deleteMatch(String id) async {
    await adminRepository.deleteMatch(id);
    loadMatches();
  }

  Future<void> updateSession(String id, Map<String, dynamic> data) async {
    await adminRepository.updateSession(id, data);
    loadSessions();
  }

  Future<void> deleteSession(String id) async {
    await adminRepository.deleteSession(id);
    loadSessions();
  }
}
