import 'package:http/http.dart' as http;
import 'package:html/parser.dart';

class WordReferenceService {

  // 缓存（防止重复请求）
  static final Map<String, Map<String, Map<String, List<String>>>> _cache = {};

  static Future<Map<String, Map<String, List<String>>>> getConjugation(String verb) async {

    final normalizedVerb = verb.trim().toLowerCase();

    // 1️⃣ 如果缓存存在，直接返回
    if (_cache.containsKey(normalizedVerb)) {
      return _cache[normalizedVerb]!;
    }

    final url =
        "https://www.wordreference.com/conj/itverbs.aspx?v=${Uri.encodeComponent(normalizedVerb)}";

    final response = await http.get(
      Uri.parse(url),
      headers: {"User-Agent": "Mozilla/5.0"},
    );

    print("Request URL: $url");
    print("Status: ${response.statusCode}");

    if (response.statusCode != 200) {
      throw Exception("Failed to load WordReference page");
    }

    final document = parse(response.body);

    Map<String, Map<String, List<String>>> result = {};

    final sections = document.querySelectorAll("div.aa");

    for (var section in sections) {

      final mood = section.querySelector("h4")?.text.trim();

      if (mood == null) continue;

      Map<String, List<String>> tenses = {};

      final tables = section.querySelectorAll("table.neoConj");

      for (var table in tables) {

        final tense = table.querySelector("th[colspan]")?.text.trim();

        if (tense == null) continue;

        final rows = table.querySelectorAll("tr");

        List<String> forms = [];

        for (var row in rows.skip(1)) {

          final pronoun = row.querySelector("th")?.text.trim();
          final verbCell = row.querySelector("td");
          final verbForm = verbCell?.text.trim();

          // 👇 打印 HTML 解析结果
          print("pronoun: $pronoun");
          print("verbCell raw: ${verbCell?.innerHtml}");
          print("verbForm text: $verbForm");

          if (pronoun != null && verbForm != null) {
            forms.add("$pronoun $verbForm");
          }
        }

        if (forms.isNotEmpty) {
          tenses[tense] = forms;
        }
      }

      if (tenses.isNotEmpty) {
        result[mood] = tenses;
      }
    }

    // 2️⃣ 写入缓存
    _cache[normalizedVerb] = result;

    return result;
  }
}