import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:pesan_code/features/projects/models/project_model.dart';

class AiService {
  final Dio _dio = Dio();

  Stream<String> sendMessageStream({
    required String baseUrl,
    required String apiKey,
    required String model,
    required List<ChatMessage> history,
  }) async* {
    final messages = history.map((m) => {
      'role': m.role.name,
      'content': m.text,
    }).toList();

    try {
      final response = await _dio.post(
        '$baseUrl/chat/completions',
        options: Options(
          headers: {
            'Authorization': 'Bearer $apiKey',
            'Content-Type': 'application/json',
          },
          responseType: ResponseType.stream,
        ),
        data: {
          'model': model,
          'messages': messages,
          'stream': true,
        },
      );

      final stream = response.data.stream;
      await for (final chunk in stream.transform(utf8.decoder).transform(const LineSplitter())) {
        if (chunk.startsWith('data: ')) {
          final data = chunk.substring(6);
          if (data == '[DONE]') break;
          
          try {
            final json = jsonDecode(data);
            final content = json['choices'][0]['delta']['content'] ?? '';
            if (content.isNotEmpty) {
              yield content;
            }
          } catch (e) {
            // Skip invalid JSON
          }
        }
      }
    } catch (e) {
      throw Exception('Error connecting to AI: $e');
    }
  }
}
