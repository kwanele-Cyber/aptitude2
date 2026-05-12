import 'package:flutter/foundation.dart';
import '../../../support/domain/repositories/support_repository.dart';
import '../../../support/domain/entities/report_entity.dart';

class SupportProvider with ChangeNotifier {
  final ISupportRepository supportRepository;

  SupportProvider({required this.supportRepository});

  List<ReportEntity> _reports = [];
  List<ReportEntity> get reports => _reports;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> loadMyReports(String userId) async {
    _isLoading = true;
    notifyListeners();

    final result = await supportRepository.getMyReports(userId);
    result.fold(
      (failure) => _reports = [],
      (reports) => _reports = reports,
    );

    _isLoading = false;
    notifyListeners();
  }
}
