import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/ai_response_entity.dart';

abstract class IaiRepository {
  Future<Either<Failure, AiResponseEntity>> sendMessage({
    required String message,
    required List<Map<String, String>> conversationHistory,
  });
}
