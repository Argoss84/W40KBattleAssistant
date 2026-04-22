import 'army_list.dart';

class PlayerSetup {
  PlayerSetup({
    required this.id,
    required this.name,
    this.team = 1,
    this.assignedArmyId,
  });

  final String id;
  final String name;
  int team;
  String? assignedArmyId;

  PlayerSetup copyWith({
    String? id,
    String? name,
    int? team,
    String? assignedArmyId,
    bool clearArmy = false,
  }) {
    return PlayerSetup(
      id: id ?? this.id,
      name: name ?? this.name,
      team: team ?? this.team,
      assignedArmyId: clearArmy ? null : assignedArmyId ?? this.assignedArmyId,
    );
  }
}

class GameSetup {
  GameSetup({
    required this.name,
    required this.players,
    required this.armies,
  });

  final String name;
  final List<PlayerSetup> players;
  final List<ArmyList> armies;
}

class PhaseInfo {
  const PhaseInfo({
    required this.phase,
    required this.turnOwner,
    required this.actions,
    required this.rules,
    required this.stratagems,
  });

  final String phase;
  final String turnOwner;
  final List<String> actions;
  final List<String> rules;
  final List<String> stratagems;
}
