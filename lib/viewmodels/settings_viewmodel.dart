import 'package:flutter/material.dart';
import '../core/services/local_storage_service.dart';

/// VIEWMODEL — configurações do usuário persistidas.
class SettingsViewModel extends ChangeNotifier {
  final LocalStorageService _storage;

  SettingsViewModel(this._storage);

  bool _alertsEnabled = true;

  bool get alertsEnabled => _alertsEnabled;

  void init() {
    _alertsEnabled = _storage.getAlertsEnabled();
    notifyListeners();
  }

  Future<void> toggleAlerts() async {
    _alertsEnabled = !_alertsEnabled;
    await _storage.setAlertsEnabled(_alertsEnabled);
    notifyListeners();
  }
}
