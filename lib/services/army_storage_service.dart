import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/army_list.dart';

class ArmyStorageService {
  static const _storageKey = 'army_lists_v1';

  Future<List<ArmyList>> loadArmies() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) {
      return <ArmyList>[];
    }

    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((item) => ArmyList.fromJson(Map<String, dynamic>.from(item as Map)))
        .toList();
  }

  Future<void> saveArmies(List<ArmyList> armies) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(armies.map((army) => army.toJson()).toList());
    await prefs.setString(_storageKey, encoded);
  }
}
