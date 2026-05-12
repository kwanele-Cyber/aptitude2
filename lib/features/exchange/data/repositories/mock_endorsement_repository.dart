import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/endorsement_entity.dart';
import '../../domain/repositories/endorsement_repository.dart';

class MockEndorsementRepository implements IEndorsementRepository {
  final List<EndorsementEntity> _endorsements = [
    EndorsementEntity(
      id: 'e1',
      skillId: 's1',
      voucherId: 'u2',
      voucherName: 'Alice Smith',
      comment: 'An absolute expert in Flutter architecture. Helped me scale my app to 10k users.',
      date: DateTime.now().subtract(const Duration(days: 10)),
    ),
    EndorsementEntity(
      id: 'e2',
      skillId: 's1',
      voucherId: 'u3',
      voucherName: 'Bob Jones',
      comment: 'Very patient mentor. The sessions are always well-structured.',
      date: DateTime.now().subtract(const Duration(days: 5)),
    ),
  ];

  @override
  Future<Either<Failure, List<EndorsementEntity>>> getEndorsementsForSkill(String skillId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final filtered = _endorsements.where((e) => e.skillId == skillId).toList();
    return Right(filtered);
  }

  @override
  Future<Either<Failure, void>> vouchForSkill({
    required String skillId,
    required String voucherId,
    required String comment,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));
    _endorsements.add(EndorsementEntity(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      skillId: skillId,
      voucherId: voucherId,
      voucherName: 'Current User', // Mock name
      comment: comment,
      date: DateTime.now(),
    ));
    return const Right(null);
  }
}
