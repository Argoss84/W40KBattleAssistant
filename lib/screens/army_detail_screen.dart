import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/army_repository.dart';

class ArmyDetailScreen extends StatelessWidget {
  const ArmyDetailScreen({required this.armyId, super.key});

  static const route = '/army-detail';
  final String armyId;

  @override
  Widget build(BuildContext context) {
    final repo = context.watch<ArmyRepository>();
    final army = repo.findById(armyId);

    if (army == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Détail de la liste')),
        body: const Center(child: Text('Liste introuvable.')),
      );
    }

    final prettyJson = const JsonEncoder.withIndent('  ').convert(army.rawJson);

    return Scaffold(
      appBar: AppBar(title: Text(army.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              'Importée le ${army.importedAt.toLocal()}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 10),
            Expanded(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white24),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(12),
                  child: SelectableText(prettyJson),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
