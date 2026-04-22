class ArmyList {
  const ArmyList({
    required this.id,
    required this.name,
    required this.rawJson,
    required this.importedAt,
  });

  final String id;
  final String name;
  final Map<String, dynamic> rawJson;
  final DateTime importedAt;

  factory ArmyList.fromJson(Map<String, dynamic> json) => ArmyList(
        id: json['id'] as String,
        name: json['name'] as String,
        rawJson: Map<String, dynamic>.from(json['rawJson'] as Map),
        importedAt: DateTime.parse(json['importedAt'] as String),
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'name': name,
        'rawJson': rawJson,
        'importedAt': importedAt.toIso8601String(),
      };
}
