import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/ai_response_entity.dart';
import '../../domain/repositories/ai_repository.dart';
import '../datasources/ai_remote_data_source.dart';

class AiRepositoryImpl implements IaiRepository {
  final AiRemoteDataSource remoteDataSource;

  AiRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, AiResponseEntity>> sendMessage({
    required String message,
    required List<Map<String, String>> conversationHistory,
  }) async {
    try {
      final response = await remoteDataSource.sendChatCompletion(
        message,
        conversationHistory,
      );
      return Right(response);
    } catch (e) {
      return Left(ServerFailure('AI request failed: ${e.toString()}'));
    }
  }
}
