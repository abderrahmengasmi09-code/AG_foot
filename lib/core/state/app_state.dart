import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppState extends ChangeNotifier {
  ThemeMode themeMode = ThemeMode.dark; // الوضع الليلي افتراضي
  bool notifyGoals = true;
  bool notifyKickoff = true;
  bool notifyRedCards = true;
  bool isGuest = true;
  String? userName;
  final Set<String> favoriteTeams = {};

  Future<void> load() async {
    final p = await SharedPreferences.getInstance();
    themeMode = (p.getBool('dark') ?? true) ? ThemeMode.dark : ThemeMode.light;
    notifyGoals = p.getBool('n_goals') ?? true;
    notifyKickoff = p.getBool('n_kick') ?? true;
    notifyRedCards = p.getBool('n_red') ?? true;
    favoriteTeams.addAll(p.getStringList('fav_teams') ?? []);
    notifyListeners();
  }

  Future<void> _save() async {
    final p = await SharedPreferences.getInstance();
    await p.setBool('dark', themeMode == ThemeMode.dark);
    await p.setBool('n_goals', notifyGoals);
    await p.setBool('n_kick', notifyKickoff);
    await p.setBool('n_red', notifyRedCards);
    await p.setStringList('fav_teams', favoriteTeams.toList());
  }

  void setDark(bool v) {
    themeMode = v ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
    _save();
  }

  void setGoals(bool v) { notifyGoals = v; notifyListeners(); _save(); }
  void setKickoff(bool v) { notifyKickoff = v; notifyListeners(); _save(); }
  void setRedCards(bool v) { notifyRedCards = v; notifyListeners(); _save(); }

  void toggleFavorite(String team) {
    favoriteTeams.contains(team) ? favoriteTeams.remove(team) : favoriteTeams.add(team);
    notifyListeners();
    _save();
  }

  // سيُربط بـ Firebase Auth في المرحلة 2
  void signInDemo() { isGuest = false; userName = 'مستخدم تجريبي'; notifyListeners(); }
  void signOut() { isGuest = true; userName = null; notifyListeners(); }
}
