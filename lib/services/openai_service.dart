import 'dart:convert';
import 'package:http/http.dart' as http;

class OpenAIService {
  static const String apiKey = "YOUR_API_KEY_HERE";

  Future<String> sendMessage(String message) async {
    if (apiKey.isEmpty) throw Exception("API Key is missing.");
    try {
      final res = await http.post(
        Uri.parse("https://api.openai.com/v1/chat/completions"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $apiKey",
        },
        body: jsonEncode({
          "model": "gpt-4o-mini",
          "messages": [{"role": "user", "content": message}]
        }),
      );
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        return data["choices"][0]["message"]["content"];
      } else {
        final errorData = jsonDecode(res.body);
        throw Exception(errorData['error']['message'] ?? "API error.");
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
