import 'dart:async';
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/agreement_entity.dart';

abstract class IAgreementRepository {
  Future<Either<Failure, AgreementEntity>> getAgreement(String agreementId);
  Future<Either<Failure, List<AgreementEntity>>> getUserAgreements(String userId);
  Future<Either<Failure, void>> createAgreement(AgreementEntity agreement);
  Future<Either<Failure, void>> updateAgreementStatus(String agreementId, String status);
  Future<Either<Failure, void>> updateAgreementTerms(String agreementId, Map<String, dynamic> fields);
  Stream<Either<Failure, List<AgreementEntity>>> streamUserAgreements(String userId);
}
