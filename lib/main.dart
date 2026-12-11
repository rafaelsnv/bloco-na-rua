import 'package:bloco_na_rua/config/dependencies.dart';
import 'package:bloco_na_rua/core/date_format.dart';
import 'package:bloco_na_rua/main_app.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:logging/logging.dart';
import 'package:marionette_flutter/marionette_flutter.dart';
import 'package:marionette_logging/marionette_logging.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  if (kDebugMode) {
    MarionetteBinding.ensureInitialized(
      MarionetteConfiguration(
        enableSessionReports: true,
        logCollector: LoggingLogCollector(),
      ),
    );
  } else {
    WidgetsFlutterBinding.ensureInitialized();
  }

  // Bricolage Grotesque + DM Sans are bundled under assets/fonts/, so disable runtime HTTP
  // fetching to guarantee an offline first paint (no fonts.gstatic.com call).
  GoogleFonts.config.allowRuntimeFetching = false;

  await dotenv.load(fileName: ".env");

  // Initialize date symbols and Intl.defaultLocale from the app locale source of truth.
  await initAppLocale();

  Logger.root.level = kDebugMode ? Level.INFO : Level.WARNING;

  // Mirror log records to the debug console (flutter run / IDE Debug Console).
  // Without this, package:logging records are only visible to VM-service
  // readers (e.g. Marionette), not the console.
  Logger.root.onRecord.listen(
    (record) => debugPrint(
      '${record.time.toIso8601String()} [${record.level.name}] '
      '${record.loggerName}: ${record.message}',
    ),
  );

  final prefs = await SharedPreferences.getInstance();
  final storedThemeIndex = prefs.getInt("THEME_MODE");
  final initialThemeMode =
      storedThemeIndex != null &&
          storedThemeIndex >= 0 &&
          storedThemeIndex < ThemeMode.values.length
      ? ThemeMode.values[storedThemeIndex]
      : ThemeMode.system;

  runApp(
    MultiProvider(
      providers: providers,
      child: MainApp(initialThemeMode: initialThemeMode),
    ),
  );
}
