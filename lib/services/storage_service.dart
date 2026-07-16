import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/day_record.dart';

class StorageService {
  static const String historyKey = "history";
  static const String usernameKey = "username";
  static const String passwordKey = "password";
  static const String loggedInKey = "loggedIn";
  static const String xpKey = "plantXP";
  static const String profileImageKey = "profileImage";
  static const String darkModeKey = "darkMode";

  // =========================
  // USERNAME
  // =========================

  static Future<void> saveUsername(
      String username,
      ) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      usernameKey,
      username,
    );
  }

  static Future<String> getUsername() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString(
      usernameKey,
    ) ??
        "Bloom User";
  }

  // =========================
  // PASSWORD
  // =========================

  static Future<void> savePassword(
      String password,
      ) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      passwordKey,
      password,
    );
  }

  static Future<String> getPassword() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString(
      passwordKey,
    ) ??
        "";
  }

  // =========================
  // CHANGE PASSWORD
  // =========================

  static Future<bool> verifyUser({
    required String username,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    final savedUsername =
        prefs.getString(usernameKey) ?? "";

    final savedPassword =
        prefs.getString(passwordKey) ?? "";

    return username == savedUsername &&
        password == savedPassword;
  }

  static Future<bool> changePassword({
    required String username,
    required String oldPassword,
    required String newPassword,
  }) async {
    final valid = await verifyUser(
      username: username,
      password: oldPassword,
    );

    if (!valid) {
      return false;
    }

    await savePassword(newPassword);

    return true;
  }

  // =========================
  // LOGIN
  // =========================

  static Future<void> saveLogin(
      bool value,
      ) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool(
      loggedInKey,
      value,
    );
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getBool(
      loggedInKey,
    ) ??
        false;
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool(
      loggedInKey,
      false,
    );
  }

  // =========================
  // DARK MODE
  // =========================

  static Future<void> saveDarkMode(
      bool value,
      ) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool(
      darkModeKey,
      value,
    );
  }

  static Future<bool> isDarkMode() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getBool(
      darkModeKey,
    ) ??
        false;
  }

  // =========================
  // PROFILE IMAGE
  // =========================

  static Future<void> saveProfileImage(
      String path,
      ) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      profileImageKey,
      path,
    );
  }

  static Future<String> getProfileImage() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString(
      profileImageKey,
    ) ??
        "";
  }

  // =========================
  // XP
  // =========================

  static Future<void> saveXP(
      int xp,
      ) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setInt(
      xpKey,
      xp,
    );
  }

  static Future<int> getXP() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getInt(
      xpKey,
    ) ??
        0;
  }

  // =========================
  // HISTORY
  // =========================

  static Future<void> saveDay(
      DayRecord record,
      ) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> history =
        prefs.getStringList(historyKey) ?? [];

    final List<DayRecord> records = history
        .map(
          (item) =>
          DayRecord.fromJson(jsonDecode(item)),
    )
        .toList();

    records.removeWhere(
          (day) => day.date == record.date,
    );

    records.add(record);

    records.sort(
          (a, b) =>
          b.date.compareTo(a.date),
    );

    history = records
        .map(
          (day) => jsonEncode(day.toJson()),
    )
        .toList();

    await prefs.setStringList(
      historyKey,
      history,
    );
  }

  static Future<List<DayRecord>>
  getHistory() async {
    final prefs = await SharedPreferences.getInstance();

    final history =
        prefs.getStringList(historyKey) ?? [];

    final List<DayRecord> records = [];

    for (final item in history) {
      try {
        records.add(
          DayRecord.fromJson(
            jsonDecode(item),
          ),
        );
      } catch (_) {}
    }

    records.sort(
          (a, b) =>
          b.date.compareTo(a.date),
    );

    return records;
  }

  // =========================
  // DELETE DAY
  // =========================

  static Future<void> deleteDay(
      String date,
      ) async {
    final prefs = await SharedPreferences.getInstance();

    List<DayRecord> records =
    await getHistory();

    records.removeWhere(
          (record) => record.date == date,
    );

    await prefs.setStringList(
      historyKey,
      records
          .map(
            (record) =>
            jsonEncode(record.toJson()),
      )
          .toList(),
    );
  }

  // =========================
  // CLEAR HISTORY
  // =========================

  static Future<void> clearHistory() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(historyKey);
  }

  // =========================
  // RESET APP
  // =========================

  static Future<void> clearEverything() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.clear();
  }

  // =========================
  // ACCOUNT EXISTS
  // =========================

  static Future<bool> accountExists() async {
    final prefs = await SharedPreferences.getInstance();

    final username =
    prefs.getString(usernameKey);

    final password =
    prefs.getString(passwordKey);

    return username != null &&
        username.isNotEmpty &&
        password != null &&
        password.isNotEmpty;
  }

  // =========================
  // DELETE ACCOUNT
  // =========================

  static Future<void> deleteAccount() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(usernameKey);
    await prefs.remove(passwordKey);
    await prefs.remove(loggedInKey);
    await prefs.remove(profileImageKey);
    await prefs.remove(darkModeKey);
  }
}