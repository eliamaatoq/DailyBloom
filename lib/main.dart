import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'screens/splash_screen.dart';
import 'services/app_data.dart';
import 'services/storage_service.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final bool darkMode =
  await StorageService.isDarkMode();

  runApp(
    ChangeNotifierProvider(
      create: (_) => AppData(),
      child: DailyBloomApp(
        darkMode: darkMode,
      ),
    ),
  );
}

class DailyBloomApp extends StatefulWidget {
  final bool darkMode;

  const DailyBloomApp({
    super.key,
    required this.darkMode,
  });

  static _DailyBloomAppState of(
      BuildContext context,
      ) {
    return context.findAncestorStateOfType<
        _DailyBloomAppState>()!;
  }

  @override
  State<DailyBloomApp> createState() =>
      _DailyBloomAppState();
}

class _DailyBloomAppState
    extends State<DailyBloomApp> {

  late bool darkMode;

  @override
  void initState() {
    super.initState();

    darkMode = widget.darkMode;
  }

  Future<void> changeTheme(
      bool value,
      ) async {
    setState(() {
      darkMode = value;
    });

    await StorageService.saveDarkMode(
      value,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: "DailyBloom",

      theme: AppTheme.lightTheme,

      darkTheme: AppTheme.darkTheme,

      themeMode: darkMode
          ? ThemeMode.dark
          : ThemeMode.light,

      home: const SplashScreen(),
    );
  }
}