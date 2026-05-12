import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/skill_entity.dart';
import '../../domain/repositories/exchange_repository.dart';
import '../datasources/exchange_remote_data_source.dart';

class ExchangeRepositoryImpl implements ExchangeRepository {
  final ExchangeRemoteDataSource remoteDataSource;

  ExchangeRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<SkillEntity>>> getSkills({String? category, String? query}) async {
    try {
      final skills = await remoteDataSource.getSkills(category: category, query: query);
      return Right(skills);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, SkillEntity>> getSkillDetails(String id) async {
    try {
      final skill = await remoteDataSource.getSkillDetails(id);
      return Right(skill);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
