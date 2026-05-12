import 'package:firebase_database/firebase_database.dart';
import '../../../../core/services/deepseek_client.dart';
import '../../domain/entities/ai_response_entity.dart';

abstract class AiRemoteDataSource {
  Future<AiResponseEntity> sendChatCompletion(
    String message,
    List<Map<String, String>> conversationHistory,
  );
}

class AiRemoteDataSourceImpl implements AiRemoteDataSource {
  final DatabaseReference _db;
  final DeepSeekClient _client;
  String? _cachedApiKey;

  AiRemoteDataSourceImpl({
    DatabaseReference? db,
    DeepSeekClient? client,
  })  : _db = db ?? FirebaseDatabase.instance.ref(),
        _client = client ?? DeepSeekClient();

  @override
  Future<AiResponseEntity> sendChatCompletion(
    String message,
    List<Map<String, String>> conversationHistory,
  ) async {
    final apiKey = await _getApiKey();
    final allMessages = [
      ...conversationHistory,
      {'role': 'user', 'content': message},
    ];

    final response = await _client.chatCompletion(
      messages: allMessages,
      apiKey: apiKey,
    );

    return AiResponseEntity(
      content: response.content,
      model: response.model,
      promptTokens: response.promptTokens,
      completionTokens: response.completionTokens,
      totalTokens: response.totalTokens,
    );
  }

  Future<String> _getApiKey() async {
    if (_cachedApiKey != null) return _cachedApiKey!;

    final snapshot = await _db.child('config/key').get();
    if (!snapshot.exists || snapshot.value == null) {
      throw Exception('DeepSeek API key not found in config.');
    }
    _cachedApiKey = snapshot.value.toString();
    return _cachedApiKey!;
  }
}
