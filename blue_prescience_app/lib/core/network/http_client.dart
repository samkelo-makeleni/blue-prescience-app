import 'dart:convert';
import 'package:http/http.dart' as http;

class HttpClient {
  final String baseUrl;
  final Map<String, String> defaultHeaders;

  HttpClient({required this.baseUrl, this.defaultHeaders = const {}});

  Uri _buildUri(String path) => Uri.parse('$baseUrl$path');

  Future<dynamic> get(String path) async {
    final res = await http.get(_buildUri(path), headers: defaultHeaders);
    return _process(res);
  }

  Future<dynamic> post(String path, {dynamic body}) async {
    final res = await http.post(_buildUri(path), headers: {...defaultHeaders, 'Content-Type': 'application/json'}, body: jsonEncode(body));
    return _process(res);
  }

  dynamic _process(http.Response res) {
    if (res.statusCode >= 200 && res.statusCode < 300) {
      if (res.body.isEmpty) return null;
      return jsonDecode(res.body);
    }
    throw Exception('Network error: ${res.statusCode}');
  }
}
