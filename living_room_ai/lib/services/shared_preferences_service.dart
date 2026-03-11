import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/living_models.dart';

class SharedPreferencesService {
  static const String _historyKey = 'living_history';
  static const String _lastProjectKey = 'living_last_project';
  static const String _settingsKey = 'living_settings';

  final SharedPreferences _prefs;

  SharedPreferencesService(this._prefs);

  static Future<SharedPreferencesService> init() async {
    final prefs = await SharedPreferences.getInstance();
    return SharedPreferencesService(prefs);
  }

  // --- Settings ---
  Future<void> saveSettings(LivingSettings settings) async {
    await _prefs.setString(_settingsKey, jsonEncode(settings.toJson()));
  }

  LivingSettings getSettings() {
    final jsonString = _prefs.getString(_settingsKey);
    if (jsonString != null) {
      try {
        return LivingSettings.fromJson(jsonDecode(jsonString));
      } catch (e) {
        return LivingSettings();
      }
    }
    return LivingSettings();
  }

  // --- Last Project ---
  Future<void> saveLastProject(LivingProject project) async {
    await _prefs.setString(_lastProjectKey, jsonEncode(project.toJson()));
  }

  LivingProject? getLastProject() {
    final jsonString = _prefs.getString(_lastProjectKey);
    if (jsonString != null) {
      try {
        return LivingProject.fromJson(jsonDecode(jsonString));
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  // --- History ---
  Future<void> saveHistory(List<LivingProject> history) async {
    final List<String> jsonStringList = history.map((e) => jsonEncode(e.toJson())).toList();
    await _prefs.setStringList(_historyKey, jsonStringList);
  }

  List<LivingProject> getHistory() {
    final jsonStringList = _prefs.getStringList(_historyKey);
    if (jsonStringList != null) {
      return jsonStringList.map((e) {
        try {
          return LivingProject.fromJson(jsonDecode(e));
        } catch (err) {
          return null;
        }
      }).whereType<LivingProject>().toList();
    }
    return [];
  }

  Future<void> addProjectToHistory(LivingProject project) async {
    final history = getHistory();
    history.add(project);
    await saveHistory(history);
    await saveLastProject(project);
  }

  Future<void> deleteProjectFromHistory(String id) async {
    final history = getHistory();
    history.removeWhere((element) => element.id == id);
    await saveHistory(history);

    final last = getLastProject();
    if(last != null && last.id == id) {
        await _prefs.remove(_lastProjectKey);
    }
  }

  // --- Reset All Data ---
  Future<void> clearAllData() async {
    await _prefs.clear();
  }
}
