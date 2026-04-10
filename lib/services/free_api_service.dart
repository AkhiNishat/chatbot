import 'dart:convert';
import 'package:http/http.dart' as http;

class FreeApiService {
  Future<String> getResponse() async {
    try {
      final res = await http.get(Uri.parse("https://catfact.ninja/fact"));
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        return "🐱 Did you know?\n${data['fact']}";
      } else {
        throw Exception("Fetch error: ${res.statusCode}");
      }
    } catch (e) {
      throw Exception("Cannot connect to server.");
    }
  }
}
