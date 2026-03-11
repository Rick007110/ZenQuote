import 'dart:convert';
import 'package:http/http.dart' as http;
import 'quote_model.dart';

class ApiService {
  static const String _url = 'https://zenquotes.io/api/random';

  Future<Quote> fetchQuote() async {
    try {
      final response = await http.get(Uri.parse(_url));

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        if (jsonList.isNotEmpty) {
          return Quote.fromJson(jsonList.first as Map<String, dynamic>);
        }
        throw Exception('No quote found');
      } else {
        throw Exception('Failed to load quote: \${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load quote: \$e');
    }
  }
}
