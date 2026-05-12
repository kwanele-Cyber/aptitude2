import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/skill_entity.dart';
import '../repositories/exchange_repository.dart';

class GetSkillsUseCase implements UseCase<List<SkillEntity>, GetSkillsParams> {
  final ExchangeRepository repository;

  GetSkillsUseCase(this.repository);

  @override
  Future<Either<Failure, List<SkillEntity>>> call(GetSkillsParams params) async {
    return await repository.getSkills(
      category: params.category,
      query: params.query,
    );
  }
}

class GetSkillsParams extends Equatable {
  final String? category;
  final String? query;

  const GetSkillsParams({this.category, this.query});

  @override
  List<Object?> get props => [category, query];
}
