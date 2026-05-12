import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/skill_entity.dart';

abstract class ExchangeRepository {
  Future<Either<Failure, List<SkillEntity>>> getSkills({String? category, String? query});
  Future<Either<Failure, SkillEntity>> getSkillDetails(String id);
}
