import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'app_theme_controller.g.dart';

const _kThemeKey = 'themeModeIndex';

@Riverpod(keepAlive: true)
class AppThemeController extends _$AppThemeController {
  late SharedPreferences _prefs;

  @override
  FutureOr<ThemeMode> build() async {
    _prefs = await SharedPreferences.getInstance();
    final saved = _prefs.getInt(_kThemeKey);
    return saved != null ? ThemeMode.values[saved] : ThemeMode.system;
  }

  void setMode(ThemeMode mode) {
    state = AsyncData(mode);
    _prefs.setInt(_kThemeKey, mode.index);
  }

  void toggle() {
    final current = state.value ?? ThemeMode.system;
    final next = current == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    setMode(next);
  }
}
