import '../models/army_list.dart';
import '../models/game_models.dart';

class PhaseEngine {
  static const List<String> phaseOrder = <String>[
    'Command phase',
    'Movement phase',
    'Shooting phase',
    'Charge phase',
    'Fight phase',
    'Battleshock phase',
  ];

  static PhaseInfo buildPhaseInfo({
    required String phase,
    required String turnOwner,
    required List<ArmyList> armies,
  }) {
    final actions = <String>[
      'Sélectionner les unités actives pour la phase.',
      'Résoudre les jets de dés puis appliquer modificateurs.',
      'Mettre à jour les pertes, objectifs et statut des unités.',
    ];

    final extractedRules = <String>[];
    final extractedStratagems = <String>[];

    for (final army in armies) {
      extractedRules.addAll(_extractStrings(army.rawJson, 'rules'));
      extractedRules.addAll(_extractStrings(army.rawJson, phase.toLowerCase()));
      extractedStratagems.addAll(_extractStrings(army.rawJson, 'stratagems'));
    }

    return PhaseInfo(
      phase: phase,
      turnOwner: turnOwner,
      actions: actions,
      rules: extractedRules.isEmpty
          ? <String>['Aucune règle spécifique détectée pour cette phase.']
          : extractedRules.take(8).toList(),
      stratagems: extractedStratagems.isEmpty
          ? <String>['Aucun stratagème extrait des listes importées.']
          : extractedStratagems.take(8).toList(),
    );
  }

  static List<String> _extractStrings(Map<String, dynamic> json, String keyHint) {
    final values = <String>[];
    void visit(dynamic value, [String? key]) {
      if (value is Map) {
        value.forEach((dynamic mapKey, dynamic mapValue) {
          visit(mapValue, mapKey.toString());
        });
      } else if (value is List) {
        for (final item in value) {
          visit(item, key);
        }
      } else if (value is String) {
        final k = key?.toLowerCase() ?? '';
        if (k.contains(keyHint.toLowerCase())) {
          values.add(value);
        }
      }
    }

    visit(json);
    return values;
  }
}
