import 'dart:convert';
import 'package:http/http.dart' as http;

class DeepSeekResponse {
  final String content;
  final String model;
  final int promptTokens;
  final int completionTokens;
  final int totalTokens;

  const DeepSeekResponse({
    required this.content,
    required this.model,
    this.promptTokens = 0,
    this.completionTokens = 0,
    this.totalTokens = 0,
  });
}

class DeepSeekClient {
  final http.Client _client;
  static const String _baseUrl = 'https://api.deepseek.com/chat/completions';

  DeepSeekClient({http.Client? client}) : _client = client ?? http.Client();

  Future<DeepSeekResponse> chatCompletion({
    required List<Map<String, String>> messages,
    required String apiKey,
  }) async {
    final response = await _client.post(
      Uri.parse(_baseUrl),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $apiKey',
      },
      body: jsonEncode({
        'model': 'deepseek-chat',
        'messages': messages,
        'stream': false,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception(
        'DeepSeek API error (${response.statusCode}): ${response.body}',
      );
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final choices = data['choices'] as List;
    final message = choices.isNotEmpty
        ? (choices[0] as Map<String, dynamic>)['message'] as Map<String, dynamic>
        : null;
    final content = message?['content'] as String? ?? '';
    final model = data['model'] as String? ?? 'deepseek-chat';
    final usage = data['usage'] as Map<String, dynamic>?;

    return DeepSeekResponse(
      content: content,
      model: model,
      promptTokens: usage?['prompt_tokens'] as int? ?? 0,
      completionTokens: usage?['completion_tokens'] as int? ?? 0,
      totalTokens: usage?['total_tokens'] as int? ?? 0,
    );
  }
}
