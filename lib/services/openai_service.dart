import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

/// 아주 단순한 OpenAI Chat Completions 클라이언트
/// 참고: https://platform.openai.com/docs/guides/chat-completions
class OpenAIService {
  final String _apiKey = dotenv.get('OPENAI_API_KEY');
  final String _baseUrl = dotenv.maybeGet('OPENAI_BASE_URL') ?? 'https://api.openai.com/v1';
  final String _model  = dotenv.maybeGet('OPENAI_MODEL') ?? 'gpt-4o-mini';

  /// system + user 대화를 보내고 assistant 응답을 돌려줌
  Future<String> chatOnce({
    required String userMessage,
    String systemPrompt = 'You are a helpful assistant.',
    List<Map<String, String>> history = const [],
  }) async {
    final uri = Uri.parse('$_baseUrl/chat/completions');

    // 단순화를 위해 history는 [(role, content)] 형태로 받음
    final messages = <Map<String, String>>[
      {'role': 'system', 'content': systemPrompt},
      ...history, // 예: [{'role': 'user','content': 'hi'}, {'role':'assistant','content':'hello'}]
      {'role': 'user', 'content': userMessage},
    ];

    final resp = await http.post(
      uri,
      headers: {
        'Authorization': 'Bearer $_apiKey',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'model': _model,
        'messages': messages,
        'temperature': 0.7,
      }),
    );

    if (resp.statusCode >= 200 && resp.statusCode < 300) {
      final data = jsonDecode(resp.body) as Map<String, dynamic>;
      final content = (data['choices'] as List).first['message']['content'] as String?;
      return content ?? '(빈 응답)';
    } else {
      // 에러 메시지 디버깅용
      throw Exception('OpenAI API error ${resp.statusCode}: ${resp.body}');
    }
  }
}
