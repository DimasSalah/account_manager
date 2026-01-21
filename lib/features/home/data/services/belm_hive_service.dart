import 'package:hive/hive.dart';

import '../models/belm_model.dart';

class BelmHiveService {
  final Box<BelmModel>box;

  BelmHiveService(this.box);

  List<BelmModel> getAllBelms() {
    return box.values.toList();
  }

  BelmModel? getBelmById(String id) {
    return box.get(id);
  }

  Future<void> addBelm(BelmModel belm) async {
    await box.put(belm.id, belm);
  }

  Future<void> updateBelm(BelmModel belm) async {
    await box.put(belm.id, belm);
  }

  Future<void> deleteBelm(String id) async {
    await box.delete(id);
  }
}