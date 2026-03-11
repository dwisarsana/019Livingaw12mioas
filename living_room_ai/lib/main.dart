import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'core/living_provider.dart';
import 'services/shared_preferences_service.dart';
import 'theme/living_theme.dart';

// Placeholder features screens
import 'features/home/home_screen.dart';
import 'features/production/production_screen.dart';
import 'features/history/history_screen.dart';
import 'features/settings/settings_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefsService = await SharedPreferencesService.init();

  runApp(
    ChangeNotifierProvider(
      create: (_) => LivingProvider(prefsService),
      child: const LivingRoomApp(),
    ),
  );
}

class LivingRoomApp extends StatelessWidget {
  const LivingRoomApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      title: 'Living Room AI',
      theme: LivingTheme.cupertinoTheme,
      home: MainNavigation(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainNavigation extends StatelessWidget {
  const MainNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<LivingProvider>(context);

    return CupertinoTabScaffold(
      backgroundColor: LivingTheme.softSand,
      tabBar: CupertinoTabBar(
        backgroundColor: LivingTheme.cupertinoTheme.barBackgroundColor,
        activeColor: LivingTheme.naturalWood,
        inactiveColor: LivingTheme.softClay,
        currentIndex: provider.currentIndex,
        onTap: (index) {
          provider.setTabIndex(index);
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.slider_horizontal_3),
            label: 'Studio',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.clock),
            label: 'History',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.settings),
            label: 'Settings',
          ),
        ],
      ),
      tabBuilder: (context, index) {
        return CupertinoTabView(
          builder: (context) {
            switch (index) {
              case 0:
                return const HomeScreen();
              case 1:
                return const ProductionScreen();
              case 2:
                return const HistoryScreen();
              case 3:
                return const SettingsScreen();
              default:
                return const HomeScreen();
            }
          },
        );
      },
    );
  }
}
