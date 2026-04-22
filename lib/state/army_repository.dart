import 'package:flutter/foundation.dart';

import '../models/army_list.dart';
import '../services/army_storage_service.dart';

class ArmyRepository extends ChangeNotifier {
  ArmyRepository(this._storageService);

  final ArmyStorageService _storageService;
  final List<ArmyList> _armies = <ArmyList>[];

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<ArmyList> get armies => List<ArmyList>.unmodifiable(_armies);

  Future<void> init() async {
    _isLoading = true;
    notifyListeners();

    final loaded = await _storageService.loadArmies();
    _armies
      ..clear()
      ..addAll(loaded);

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addArmy(ArmyList army) async {
    _armies.add(army);
    await _storageService.saveArmies(_armies);
    notifyListeners();
  }

  ArmyList? findById(String id) {
    for (final army in _armies) {
      if (army.id == id) {
        return army;
      }
    }
    return null;
  }
}
