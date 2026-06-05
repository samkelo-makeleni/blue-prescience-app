import 'api_service.dart';
import '../models/asset_item.dart';

class AssetService {
  final ApiService api;

  AssetService(this.api);

  Future<List<AssetItem>> fetchAssets() async {
    final response = await api.get('/assets');
    if (response['ok'] == true) {
      return (response['data'] as List)
          .map((item) => AssetItem.fromJson(item as Map<String, dynamic>))
          .toList();
    }
    return [];
  }

  Future<bool> addAsset(AssetItem item) async {
    final response = await api.post('/assets', item.toJson());
    return response['ok'] == true;
  }
}
