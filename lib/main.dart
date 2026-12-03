import 'package:material_ui/material_ui.dart';

import 'home_screen.dart';

void main() {
  runApp(const DevCardApp());
}

class DevCardApp extends StatefulWidget {
  const DevCardApp({super.key});

  @override
  State<DevCardApp> createState() => _DevCardAppState();
}

class _DevCardAppState extends State<DevCardApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Візитівка розробника',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
        ),
      ),
      home: HomeScreen(onToggleTheme: _toggleTheme),
    );
  }
}