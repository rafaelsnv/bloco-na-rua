import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:shared_preferences/shared_preferences.dart";

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit([super.initialMode = ThemeMode.system]);

  static const String _key = "THEME_MODE";

  /// True once the user has explicitly picked a mode. It lets a late [load()]
  /// detect that its persisted value is stale and must not clobber the newer
  /// in-memory state (startup race — see L4).
  bool _userChanged = false;

  /// Loads persisted ThemeMode from SharedPreferences.
  /// On first launch (no stored value), derives from system brightness and
  /// persists it. If the user already toggled a mode while this async load was
  /// in flight, it leaves the newer in-memory state untouched.
  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    // A user toggle emitted before we resolved wins: never overwrite it.
    if (_userChanged) return;
    final storedIndex = prefs.getInt(_key);
    final hasStored =
        storedIndex != null &&
        storedIndex >= 0 &&
        storedIndex < ThemeMode.values.length;
    final mode = hasStored ? ThemeMode.values[storedIndex] : ThemeMode.system;
    if (state != mode) emit(mode);
    // Only write on first launch; avoid rewriting an already-persisted value.
    if (!hasStored) await prefs.setInt(_key, mode.index);
  }

  /// Returns true if dark mode is enabled:
  /// - Explicitly set to dark → true
  /// - Explicitly set to light → false
  /// - System mode (null stored) → derive from current system brightness
  bool isDarkModeEnabled(BuildContext context) {
    if (state == ThemeMode.dark) return true;
    if (state == ThemeMode.light) return false;
    // ThemeMode.system
    return MediaQuery.platformBrightnessOf(context) == Brightness.dark;
  }

  /// Sets dark mode on or off.
  /// When enabling → ThemeMode.dark
  /// When disabling → ThemeMode.light
  /// Clears "system" choice by storing an explicit value.
  Future<void> setDarkMode(bool enabled) async {
    _userChanged = true;
    final newMode = enabled ? ThemeMode.dark : ThemeMode.light;
    if (state == newMode) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_key, newMode.index);
    emit(newMode);
  }

  /// Returns to the device default by selecting [ThemeMode.system].
  /// Persists the choice so it survives a restart (M8: makes system reachable
  /// again after an explicit light/dark selection).
  Future<void> setSystemMode() async {
    _userChanged = true;
    if (state == ThemeMode.system) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_key, ThemeMode.system.index);
    emit(ThemeMode.system);
  }
}
