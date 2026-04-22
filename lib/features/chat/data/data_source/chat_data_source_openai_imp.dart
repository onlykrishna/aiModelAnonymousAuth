import 'dart:convert';
import 'package:ai_explorer/core/error_handling/exceptions.dart';
import 'package:ai_explorer/core/utils/app_constants.dart';
import 'package:ai_explorer/features/ai_models/domain/model/ai_model_model.dart';
import 'package:ai_explorer/features/chat/data/data_source/chat_data_source.dart';
import 'package:ai_explorer/features/chat/domain/model/chat_message_model.dart';
import 'package:http/http.dart' as http;

class ChatDataSourceOpenAiImp implements ChatDataSource {
  static const _apiUrl = 'https://api.groq.com/openai/v1/chat/completions';
  static const _model = 'llama-3.3-70b-versatile';

  @override
  Future<String> sendMessage({
    required String userMessage,
    required AiModelModel aboutModel,
    required List<ChatMessageModel> history,
  }) async {
    final messages = [
      {'role': 'system', 'content': _buildSystemPrompt(aboutModel)},
      ...history
          .where((m) => m.role != ChatRole.system)
          .map((m) => {
                'role': m.role.name,
                'content': m.content,
              }),
      {'role': 'user', 'content': userMessage},
    ];

    try {
      final response = await http
          .post(
            Uri.parse(_apiUrl),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer ${AppConstants.groqApiKey}',
            },
            body: jsonEncode({
              'model': _model,
              'messages': messages,
              'max_tokens': 500,
              'temperature': 0.7,
            }),
          )
          .timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['choices'][0]['message']['content'] as String;
      } else {
        throw ServerException(
          message: 'OpenAI API error: ${response.statusCode}',
        );
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      if (e is http.ClientException) {
        throw const ServerException(message: 'Network error: Please check your internet connection.');
      }
      if (e is Exception && e.toString().contains('TimeoutException')) {
        throw const ServerException(message: 'Request timed out. Please try again.');
      }
      throw ServerException(message: 'Chat Error: ${e.toString()}');
    }
  }

  String _buildSystemPrompt(AiModelModel model) {
    return """
You are an expert assistant for the AI Explorer app. The user is currently viewing the "${model.name}" model by ${model.company}.

Here is everything you know about this model:
- Category: ${model.category}
- Description: ${model.description}
- How it works: ${model.howItWorks}
- Pros: ${model.pros.join(', ')}
- Cons: ${model.cons.join(', ')}
- Use Cases: ${model.useCases.join(', ')}
- Pricing: ${model.pricing}
- API Endpoint: ${model.apiEndpoint}
- Implementation: ${model.implementationGuide}

Answer questions concisely and accurately about this model.
Use markdown formatting for code snippets. Keep answers under 200 words unless asked for more.
If asked about other models, briefly compare but bring focus back to ${model.name}.
""";
  }
}
