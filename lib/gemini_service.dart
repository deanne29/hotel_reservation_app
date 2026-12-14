
import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiService {
  static const String _apiKey = String.fromEnvironment(
    'GEMINI_API_KEY',
  );

  final GenerativeModel _model = GenerativeModel(
    model: 'gemini-3.5-flash-lite',
    apiKey: _apiKey,
  );

  Future<String> askQuestion(String question) async {
    if (_apiKey.isEmpty) {
      throw Exception('Gemini API key is missing.');
    }

    if (question.trim().isEmpty) {
      throw Exception('Please enter a question.');
    }

    try {
      final response = await _model
          .generateContent([
            Content.text(question),
          ])
          .timeout(const Duration(seconds: 30));

      if (response.text == null || response.text!.isEmpty) {
        throw Exception('Gemini returned an empty response.');
      }

      return response.text!;
    } on GenerativeAIException catch (e) {
      throw Exception('Gemini API error: ${e.message}');
    } catch (e) {
      if (e.toString().contains('TimeoutException')) {
        throw Exception('Request timed out. Please try again.');
      }

      rethrow;
    }
  }
}
