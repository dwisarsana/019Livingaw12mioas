import 'package:flutter/cupertino.dart';
import '../models/living_models.dart';
import '../services/shared_preferences_service.dart';

class LivingProvider extends ChangeNotifier {
  final SharedPreferencesService _prefsService;

  LivingProvider(this._prefsService) {
    _loadData();
  }

  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  LivingSettings _settings = LivingSettings();
  LivingSettings get settings => _settings;

  LivingProject? _lastProject;
  LivingProject? get lastProject => _lastProject;

  List<LivingProject> _history = [];
  List<LivingProject> get history => _history;

  void _loadData() {
    _settings = _prefsService.getSettings();
    _lastProject = _prefsService.getLastProject();
    _history = _prefsService.getHistory();
    notifyListeners();
  }

  void setTabIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }

  Future<void> updateSettings(LivingSettings newSettings) async {
    _settings = newSettings;
    await _prefsService.saveSettings(_settings);
    notifyListeners();
  }

  Future<void> addProject(LivingProject project) async {
    await _prefsService.addProjectToHistory(project);
    _lastProject = project;
    _history = _prefsService.getHistory();
    notifyListeners();
  }

  Future<void> deleteProject(String id) async {
    await _prefsService.deleteProjectFromHistory(id);
    _lastProject = _prefsService.getLastProject();
    _history = _prefsService.getHistory();
    notifyListeners();
  }

  Future<void> clearAllData() async {
    await _prefsService.clearAllData();
    _settings = LivingSettings();
    _lastProject = null;
    _history = [];
    notifyListeners();
  }
}
