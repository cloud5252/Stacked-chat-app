import 'package:google_generative_ai/google_generative_ai.dart';

class MetaService {
  static const String apiKey = "AIzaSyCLRnc_gF7cbnAQ_5wo8ziHSLdBNddpaYg";

  static Future<String> translateToEnglish(String message) async {
    try {
      final model = GenerativeModel(model: 'gemini-2.5-flash', apiKey: apiKey);

      final content = [Content.text(message)];

      final response = await model.generateContent(content);

      if (response.text != null) {
        return response.text!.trim();
      } else {
        return "No response from Gemini";
      }
    } catch (e) {
      print("❌ Package Error: $e");
      return "Error: $e";
    }
  }
}
