import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../services/app_state.dart';
import '../pool/word_pool_screen.dart';
import '../profile/stats_profile_screen.dart';
import '../quiz/quiz_screen.dart';
import 'home_dashboard_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final poolCount = appState.profile?.wrongWordPool.length ?? 0;

    final pages = const [
      HomeDashboardScreen(),
      QuizSetupTabScreen(),
      WordPoolScreen(),
      StatsProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (idx) => setState(() => _currentIndex = idx),
        height: 70,
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard_rounded),
            label: 'Ana Sayfa',
          ),
          const NavigationDestination(
            icon: Icon(Icons.quiz_outlined),
            selectedIcon: Icon(Icons.quiz_rounded),
            label: 'Quiz',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: poolCount > 0,
              backgroundColor: AppColors.danger,
              label: Text('$poolCount'),
              child: const Icon(Icons.layers_outlined),
            ),
            selectedIcon: Badge(
              isLabelVisible: poolCount > 0,
              backgroundColor: AppColors.danger,
              label: Text('$poolCount'),
              child: const Icon(Icons.layers_rounded),
            ),
            label: 'Havuz',
          ),
          const NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart_rounded),
            label: 'Analiz',
          ),
        ],
      ),
    );
  }
}
