import 'package:flutter_test/flutter_test.dart';
import 'package:w40k_battle_assistant/models/army_list.dart';
import 'package:w40k_battle_assistant/services/phase_engine.dart';

void main() {
  test('extracts rule-like fields from army json', () {
    final army = ArmyList(
      id: '1',
      name: 'Test Army',
      rawJson: <String, dynamic>{
        'rules': <String>['FNP 5+'],
        'stratagems': <String>['Relance offensive'],
      },
      importedAt: DateTime.utc(2026, 1, 1),
    );

    final info = PhaseEngine.buildPhaseInfo(
      phase: 'Shooting phase',
      turnOwner: 'Alice',
      armies: <ArmyList>[army],
    );

    expect(info.rules, contains('FNP 5+'));
    expect(info.stratagems, contains('Relance offensive'));
  });
}
