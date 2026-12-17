import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'screens/auth/login_screen.dart';
import 'screens/home/main_shell.dart';
import 'services/app_state.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (_) => AppState()..init(),
      child: const LexiExamApp(),
    ),
  );
}

class LexiExamApp extends StatelessWidget {
  const LexiExamApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();

    return MaterialApp(
      title: 'LexiExam: YDT • YÖKDİL • YDS',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme(),
      darkTheme: AppTheme.darkTheme(),
      themeMode: appState.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: appState.isLoading
          ? const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            )
          : (appState.isLoggedIn
              ? const MainShell()
              : const LoginScreen()),
    );
  }
}
