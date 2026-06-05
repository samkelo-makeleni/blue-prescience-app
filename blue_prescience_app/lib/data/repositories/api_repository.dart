import '../../core/network/http_client.dart';

class ApiRepository {
  final HttpClient client;

  ApiRepository(this.client);

  Future<dynamic> get(String path) async => client.get(path);

  Future<dynamic> post(String path, dynamic body) async => client.post(path, body: body);
}
