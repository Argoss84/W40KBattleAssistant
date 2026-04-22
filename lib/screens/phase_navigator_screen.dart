import 'package:flutter/material.dart';

import '../models/army_list.dart';
import '../models/game_models.dart';
import '../services/phase_engine.dart';

class PhaseNavigatorScreen extends StatefulWidget {
  const PhaseNavigatorScreen({required this.setup, super.key});

  final GameSetup setup;

  @override
  State<PhaseNavigatorScreen> createState() => _PhaseNavigatorScreenState();
}

class _PhaseNavigatorScreenState extends State<PhaseNavigatorScreen> {
  int _playerIndex = 0;
  int _phaseIndex = 0;

  void _next() {
    setState(() {
      if (_phaseIndex < PhaseEngine.phaseOrder.length - 1) {
        _phaseIndex++;
      } else {
        _phaseIndex = 0;
        _playerIndex = (_playerIndex + 1) % widget.setup.players.length;
      }
    });
  }

  void _previous() {
    setState(() {
      if (_phaseIndex > 0) {
        _phaseIndex--;
      } else {
        _phaseIndex = PhaseEngine.phaseOrder.length - 1;
        _playerIndex = (_playerIndex - 1 + widget.setup.players.length) %
            widget.setup.players.length;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentPlayer = widget.setup.players[_playerIndex];
    final currentPhase = PhaseEngine.phaseOrder[_phaseIndex];

    final activeArmy = widget.setup.armies
        .where((army) => army.id == currentPlayer.assignedArmyId)
        .toList();
    final enemyArmies = widget.setup.players
        .where((player) => player.team != currentPlayer.team)
        .map((player) => player.assignedArmyId)
        .whereType<String>()
        .map(
          (id) => widget.setup.armies.firstWhere(
            (army) => army.id == id,
          ),
        )
        .toList();

    final relevantArmies = <ArmyList>[...activeArmy, ...enemyArmies];

    final info = PhaseEngine.buildPhaseInfo(
      phase: currentPhase,
      turnOwner: currentPlayer.name,
      armies: relevantArmies,
    );

    return Scaffold(
      appBar: AppBar(title: Text('Partie : ${widget.setup.name}')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Tour de ${info.turnOwner}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      info.phase,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView(
                children: <Widget>[
                  _Section(title: 'Actions de phase', items: info.actions),
                  _Section(title: 'Règles applicables', items: info.rules),
                  _Section(
                    title: 'Stratagèmes suggérés',
                    items: info.stratagems,
                  ),
                ],
              ),
            ),
            Row(
              children: <Widget>[
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _previous,
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Phase précédente'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _next,
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text('Phase suivante'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.items});

  final String title;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(title, style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            ...items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const Text('• '),
                    Expanded(child: Text(item)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
