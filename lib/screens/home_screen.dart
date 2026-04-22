import 'package:flutter/material.dart';

import 'add_army_screen.dart';
import 'army_list_screen.dart';
import 'game_setup_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const route = '/';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Warhammer 40,000 Battle Assistant')),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: <Color>[Color(0xFF170A30), Color(0xFF05020D)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const SizedBox(height: 24),
            Text(
              'Bienvenue, Commandant',
              style: Theme.of(context).textTheme.headlineMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            const Text(
              'Préparez vos listes, configurez votre partie et pilotez chaque phase du combat.',
              textAlign: TextAlign.center,
            ),
            const Spacer(),
            ElevatedButton.icon(
              onPressed: () => Navigator.pushNamed(context, AddArmyScreen.route),
              icon: const Icon(Icons.upload_file),
              label: const Text('1 - Ajouter une liste d\'armée'),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () => Navigator.pushNamed(context, ArmyListScreen.route),
              icon: const Icon(Icons.list_alt),
              label: const Text('2 - Voir ses listes d\'armées'),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () => Navigator.pushNamed(context, GameSetupScreen.route),
              icon: const Icon(Icons.sports_martial_arts),
              label: const Text('3 - Créer une partie'),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
