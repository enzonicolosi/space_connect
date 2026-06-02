import 'package:flutter/material.dart';
import '../data/models/debris_model.dart';
import '../data/repositories/debris_repository.dart';

enum ViewState { idle, loading, success, error }

/// VIEWMODEL — gerencia estado da lista de debris.
/// Views escutam via Consumer<DebrisViewModel>.
class DebrisViewModel extends ChangeNotifier {
  final DebrisRepository _repository;

  DebrisViewModel(this._repository);

  ViewState _state       = ViewState.idle;
  List<DebrisModel> _all = [];
  String _filterRisk     = 'all';
  String _errorMessage   = '';

  // ── Getters ───────────────────────────────────────────────

  ViewState get state => _state;
  String get errorMessage => _errorMessage;
  String get filterRisk => _filterRisk;

  List<DebrisModel> get debrisList {
    if (_filterRisk == 'all') return _all;
    return _all.where((d) => d.riskLevel == _filterRisk).toList();
  }

  int get totalCount    => _all.length;
  int get criticalCount => _all.where((d) => d.riskLevel == 'critical').length;
  int get highCount     => _all.where((d) => d.riskLevel == 'high').length;
  int get mediumCount   => _all.where((d) => d.riskLevel == 'medium').length;
  int get lowCount      => _all.where((d) => d.riskLevel == 'low').length;

  Map<String, int> get riskSummary => {
    'critical': criticalCount,
    'high':     highCount,
    'medium':   mediumCount,
    'low':      lowCount,
  };

  // ── Actions ───────────────────────────────────────────────

  Future<void> loadDebris() async {
    _state = ViewState.loading;
    notifyListeners();

    try {
      _all   = await _repository.getDebrisList();
      _state = ViewState.success;
    } catch (e) {
      _errorMessage = 'Falha ao carregar dados: $e';
      _state        = ViewState.error;
    }

    notifyListeners();
  }

  void setFilter(String risk) {
    _filterRisk = risk;
    notifyListeners();
  }
}
