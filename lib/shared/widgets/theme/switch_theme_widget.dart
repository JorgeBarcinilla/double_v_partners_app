import 'package:day_night_switcher/day_night_switcher.dart';
import 'package:double_v_partners_app/config/theme/app_theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SwitchThemeWidget extends ConsumerWidget {
  const SwitchThemeWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref
        .watch(appThemeControllerProvider)
        .maybeWhen(orElse: () => ThemeMode.system, data: (mode) => mode);
    return DayNightSwitcherIcon(
      isDarkModeEnabled: themeMode == ThemeMode.dark,
      cloudsColor: Colors.transparent,
      nightBackgroundColor: Colors.grey[800],
      onStateChanged: (isDark) {
        ref
            .read(appThemeControllerProvider.notifier)
            .setMode(isDark ? ThemeMode.dark : ThemeMode.light);
      },
    );
  }
}
