import 'dart:convert';
import 'package:http/http.dart' as http;

class GoogleTranslateService {
  static Future<String> translate(String text) async {
    final url =
        "https://translate.googleapis.com/translate_a/single?client=gtx&sl=auto&tl=zh-CN&dt=t&q=${Uri.encodeComponent(text)}";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data[0][0][0];
    } else {
      throw Exception("Translation failed");
    }
  }
}