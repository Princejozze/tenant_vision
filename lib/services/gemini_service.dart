import 'dart:async';
import 'dart:typed_data';

import 'package:firebase_vertexai/firebase_vertexai.dart';

class GeminiService {
  final GenerativeModel _model;

  GeminiService() : _model = FirebaseVertexAI.instance.generativeModel(model: 'gemini-1.5-flash');

  Future<String> generateText(String promptText) async {
    try {
      final response = await _model.generateContent([Content.text(promptText)]);
      return response.text ?? 'No response from model.';
    } catch (e) {
      return 'Error generating text: $e';
    }
  }

  Future<String> analyzeImage(String promptText, Uint8List imageData) async {
    try {
      final content = Content.multi([
        TextPart(promptText),
        DataPart('image/jpeg', imageData),
      ]);

      final response = await _model.generateContent([content]);
      return response.text ?? 'No response from model.';
    } catch (e) {
      return 'Error analyzing image: $e';
    }
  }
}
