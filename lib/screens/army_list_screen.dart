import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/army_repository.dart';
import 'army_detail_screen.dart';

class ArmyListScreen extends StatelessWidget {
  const ArmyListScreen({super.key});

  static const route = '/army-lists';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mes listes d\'armées')),
      body: Consumer<ArmyRepository>(
        builder: (_, repo, __) {
          if (repo.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (repo.armies.isEmpty) {
            return const Center(
              child: Text('Aucune liste enregistrée pour le moment.'),
            );
          }
          return ListView.separated(
            itemCount: repo.armies.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (_, index) {
              final army = repo.armies[index];
              return ListTile(
                title: Text(army.name),
                subtitle: Text('Importée le ${army.importedAt.toLocal()}'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.pushNamed(
                  context,
                  ArmyDetailScreen.route,
                  arguments: army.id,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
