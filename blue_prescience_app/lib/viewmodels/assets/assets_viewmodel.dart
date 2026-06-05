import 'package:flutter/material.dart';
import '../../data/models/asset_item.dart';
import '../../data/services/asset_service.dart';

class AssetsViewModel extends ChangeNotifier {
  final AssetService service;

  List<AssetItem> assets = [];
  bool loading = false;

  AssetsViewModel(this.service) {
    loadAssets();
  }

  Future<void> loadAssets() async {
    loading = true;
    notifyListeners();
    assets = await service.fetchAssets();
    loading = false;
    notifyListeners();
  }
}
