import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'screens/add_army_screen.dart';
import 'screens/army_detail_screen.dart';
import 'screens/army_list_screen.dart';
import 'screens/game_setup_screen.dart';
import 'screens/home_screen.dart';
import 'services/army_storage_service.dart';
import 'state/army_repository.dart';

void main() {
  runApp(const W40KBattleAssistantApp());
}

class W40KBattleAssistantApp extends StatelessWidget {
  const W40KBattleAssistantApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ArmyRepository>(
      create: (_) => ArmyRepository(ArmyStorageService())..init(),
      child: MaterialApp(
        title: 'W40K Battle Assistant',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepPurple,
            brightness: Brightness.dark,
          ),
          useMaterial3: true,
        ),
        routes: <String, WidgetBuilder>{
          HomeScreen.route: (_) => const HomeScreen(),
          AddArmyScreen.route: (_) => const AddArmyScreen(),
          ArmyListScreen.route: (_) => const ArmyListScreen(),
          GameSetupScreen.route: (_) => const GameSetupScreen(),
        },
        onGenerateRoute: (settings) {
          if (settings.name == ArmyDetailScreen.route) {
            final id = settings.arguments! as String;
            return MaterialPageRoute<void>(
              builder: (_) => ArmyDetailScreen(armyId: id),
            );
          }
          return null;
        },
        initialRoute: HomeScreen.route,
      ),
    );
  }
}
