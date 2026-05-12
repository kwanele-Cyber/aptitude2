import 'dart:async';
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/agreement_entity.dart';
import '../../domain/repositories/agreement_repository.dart';
import '../datasources/agreement_remote_data_source.dart';
import '../models/agreement_model.dart';

class AgreementRepositoryImpl implements IAgreementRepository {
  final AgreementRemoteDataSource remoteDataSource;

  AgreementRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, AgreementEntity>> getAgreement(String agreementId) async {
    try {
      final agreement = await remoteDataSource.getAgreement(agreementId);
      if (agreement == null) {
        return Left(ServerFailure('Agreement not found'));
      }
      return Right(agreement);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch agreement: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<AgreementEntity>>> getUserAgreements(String userId) async {
    try {
      final agreements = await remoteDataSource.getUserAgreements(userId);
      return Right(agreements);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch user agreements: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> createAgreement(AgreementEntity agreement) async {
    try {
      final model = AgreementModel(
        id: agreement.id,
        matchId: agreement.matchId,
        providerId: agreement.providerId,
        receiverId: agreement.receiverId,
        skillId: agreement.skillId,
        terms: agreement.terms,
        duration: agreement.duration,
        frequency: agreement.frequency,
        status: agreement.status,
        createdAt: agreement.createdAt,
        updatedAt: agreement.updatedAt,
        rejectedReason: agreement.rejectedReason,
        counteredBy: agreement.counteredBy,
        initiatorName: agreement.initiatorName,
        responderName: agreement.responderName,
        initiatorSkillTitle: agreement.initiatorSkillTitle,
        responderSkillTitle: agreement.responderSkillTitle,
      );
      await remoteDataSource.createAgreement(model);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to create agreement: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> updateAgreementStatus(String agreementId, String status) async {
    try {
      await remoteDataSource.updateAgreementStatus(agreementId, status);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to update agreement: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> updateAgreementTerms(String agreementId, Map<String, dynamic> fields) async {
    try {
      await remoteDataSource.updateAgreementTerms(agreementId, fields);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to update agreement terms: ${e.toString()}'));
    }
  }

  @override
  Stream<Either<Failure, List<AgreementEntity>>> streamUserAgreements(String userId) {
    return remoteDataSource.streamUserAgreements(userId).map(
      (agreements) => Right<Failure, List<AgreementEntity>>(agreements),
    ).handleError(
      (e) => Left<Failure, List<AgreementEntity>>(ServerFailure(e.toString())),
    );
  }
}
