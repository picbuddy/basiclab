import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

/// Firebase Functions 프록시를 호출하는 서비스
class OpenAIResponsesService {
  final String _backend = dotenv.get('BACKEND_URL');

  Future<String> chatOnce({
    required String userMessage,
    String systemPrompt = 'You are a helpful assistant.',
    List<Map<String, String>> history = const [],
    double temperature = 0.7,
  }) async {
    final uri = Uri.parse(_backend);

    final resp = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'userMessage': userMessage,
        'history': history, // [{role, content}]
        'systemPrompt': systemPrompt,
        'temperature': temperature,
      }),
    );

    if (resp.statusCode >= 200 && resp.statusCode < 300) {
      final data = jsonDecode(resp.body) as Map<String, dynamic>;
      if (data['ok'] == true) {
        final text = (data['text'] as String?)?.trim();
        return (text == null || text.isEmpty) ? '(빈 응답)' : text;
      }
      throw Exception('Backend error: ${data['error']}');
    } else {
      // 백엔드가 전달한 OpenAI 에러(401/429 등)도 여기로 들어옴
      throw Exception('HTTP ${resp.statusCode}: ${resp.body}');
    }
  }
}
