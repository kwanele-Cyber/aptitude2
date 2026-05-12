import 'dart:async';
import 'package:firebase_database/firebase_database.dart';
import '../models/agreement_model.dart';

abstract class AgreementRemoteDataSource {
  Future<AgreementModel?> getAgreement(String agreementId);
  Future<List<AgreementModel>> getUserAgreements(String userId);
  Future<void> createAgreement(AgreementModel agreement);
  Future<void> updateAgreementStatus(String agreementId, String status);
  Future<void> updateAgreementTerms(String agreementId, Map<String, dynamic> fields);
  Stream<List<AgreementModel>> streamUserAgreements(String userId);
}

class AgreementRemoteDataSourceImpl implements AgreementRemoteDataSource {
  final DatabaseReference _db;

  AgreementRemoteDataSourceImpl({DatabaseReference? db})
      : _db = db ?? FirebaseDatabase.instance.ref();

  @override
  Future<AgreementModel?> getAgreement(String agreementId) async {
    final snapshot = await _db.child('agreements/$agreementId').get();
    if (!snapshot.exists || snapshot.value == null) return null;
    return AgreementModel.fromJson(
      Map<String, dynamic>.from(snapshot.value as Map),
      agreementId,
    );
  }

  @override
  Future<List<AgreementModel>> getUserAgreements(String userId) async {
    final snapshot = await _db.child('agreements').get();
    if (!snapshot.exists || snapshot.value == null) return [];

    final agreements = <AgreementModel>[];
    final data = Map<String, dynamic>.from(snapshot.value as Map);
    data.forEach((key, value) {
      final agreement = AgreementModel.fromJson(
        Map<String, dynamic>.from(value as Map), key,
      );
      if (agreement.providerId == userId || agreement.receiverId == userId) {
        agreements.add(agreement);
      }
    });
    return agreements;
  }

  @override
  Future<void> createAgreement(AgreementModel agreement) async {
    final ref = _db.child('agreements').push();
    await ref.set(agreement.toJson());
  }

  @override
  Future<void> updateAgreementStatus(String agreementId, String status) async {
    await _db.child('agreements/$agreementId/status').set(status);
    await _db.child('agreements/$agreementId/updatedAt').set(
      DateTime.now().toIso8601String(),
    );
  }

  @override
  Future<void> updateAgreementTerms(String agreementId, Map<String, dynamic> fields) async {
    final updates = Map<String, dynamic>.from(fields);
    updates['updatedAt'] = DateTime.now().toIso8601String();
    await _db.child('agreements/$agreementId').update(updates);
  }

  @override
  Stream<List<AgreementModel>> streamUserAgreements(String userId) {
    return _db.child('agreements').onValue.map((event) {
      final agreements = <AgreementModel>[];
      if (event.snapshot.value == null) return agreements;
      final data = Map<String, dynamic>.from(event.snapshot.value as Map);
      data.forEach((key, value) {
        final agreement = AgreementModel.fromJson(
          Map<String, dynamic>.from(value as Map), key,
        );
        if (agreement.providerId == userId || agreement.receiverId == userId) {
          agreements.add(agreement);
        }
      });
      return agreements;
    });
  }
}
