import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/game_models.dart';
import '../state/army_repository.dart';
import 'phase_navigator_screen.dart';

class GameSetupScreen extends StatefulWidget {
  const GameSetupScreen({super.key});

  static const route = '/game-setup';

  @override
  State<GameSetupScreen> createState() => _GameSetupScreenState();
}

class _GameSetupScreenState extends State<GameSetupScreen> {
  final _gameNameController = TextEditingController();
  final _playerNameController = TextEditingController();

  final List<PlayerSetup> _players = <PlayerSetup>[];

  @override
  void dispose() {
    _gameNameController.dispose();
    _playerNameController.dispose();
    super.dispose();
  }

  void _addPlayer() {
    final name = _playerNameController.text.trim();
    if (name.isEmpty) {
      return;
    }
    setState(() {
      _players.add(
        PlayerSetup(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          name: name,
        ),
      );
      _playerNameController.clear();
    });
  }

  bool _canLaunch(List armies) {
    if (_gameNameController.text.trim().isEmpty || _players.length < 2) {
      return false;
    }
    if (armies.isEmpty) {
      return false;
    }
    for (final player in _players) {
      if (player.assignedArmyId == null) {
        return false;
      }
    }
    return true;
  }

  void _launchBattle(List armies) {
    final ready = _canLaunch(armies);
    if (!ready) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Partie incomplète : nom, 2 joueurs min et armée assignée à chaque joueur.',
          ),
        ),
      );
      return;
    }

    final gameSetup = GameSetup(
      name: _gameNameController.text.trim(),
      players: _players,
      armies: context.read<ArmyRepository>().armies,
    );

    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => PhaseNavigatorScreen(setup: gameSetup),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final armies = context.watch<ArmyRepository>().armies;

    return Scaffold(
      appBar: AppBar(title: const Text('Créer une partie')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            TextField(
              controller: _gameNameController,
              decoration: const InputDecoration(
                labelText: 'Nom de la partie',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: <Widget>[
                Expanded(
                  child: TextField(
                    controller: _playerNameController,
                    decoration: const InputDecoration(
                      labelText: 'Nom du joueur',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: _addPlayer,
                  child: const Text('Ajouter'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: _players.isEmpty
                  ? const Center(
                      child: Text('Ajoutez des joueurs pour démarrer.'),
                    )
                  : ListView.builder(
                      itemCount: _players.length,
                      itemBuilder: (_, index) {
                        final player = _players[index];
                        return Card(
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: <Widget>[
                                Text(
                                  player.name,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium,
                                ),
                                const SizedBox(height: 8),
                                DropdownButtonFormField<int>(
                                  value: player.team,
                                  decoration: const InputDecoration(
                                    labelText: 'Équipe',
                                    border: OutlineInputBorder(),
                                  ),
                                  items: const <DropdownMenuItem<int>>[
                                    DropdownMenuItem(
                                      value: 1,
                                      child: Text('Équipe 1'),
                                    ),
                                    DropdownMenuItem(
                                      value: 2,
                                      child: Text('Équipe 2'),
                                    ),
                                  ],
                                  onChanged: (value) {
                                    if (value == null) return;
                                    setState(() => player.team = value);
                                  },
                                ),
                                const SizedBox(height: 8),
                                DropdownButtonFormField<String>(
                                  value: player.assignedArmyId,
                                  decoration: const InputDecoration(
                                    labelText: 'Liste d\'armée assignée',
                                    border: OutlineInputBorder(),
                                  ),
                                  items: armies
                                      .map(
                                        (army) => DropdownMenuItem<String>(
                                          value: army.id,
                                          child: Text(army.name),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: armies.isEmpty
                                      ? null
                                      : (value) => setState(
                                            () => player.assignedArmyId = value,
                                          ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
            FilledButton.icon(
              onPressed: () => _launchBattle(armies),
              icon: const Icon(Icons.play_arrow),
              label: const Text('Lancer la partie'),
            ),
          ],
        ),
      ),
    );
  }
}
