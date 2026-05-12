import 'package:flutter/foundation.dart';
import '../../domain/repositories/agreement_repository.dart';
import '../../domain/entities/agreement_entity.dart';

class AgreementProvider with ChangeNotifier {
  final IAgreementRepository agreementRepository;

  AgreementProvider({required this.agreementRepository});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> createAgreement(AgreementEntity agreement) async {
    _isLoading = true;
    notifyListeners();

    final result = await agreementRepository.createAgreement(agreement);
    result.fold(
      (failure) => null,
      (_) => null,
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<void> updateAgreementStatus(String agreementId, String status) async {
    _isLoading = true;
    notifyListeners();

    await agreementRepository.updateAgreementStatus(agreementId, status);

    _isLoading = false;
    notifyListeners();
  }
}
