import 'package:antam_manager/core/providers/hive_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../models/belm_model.dart';
import '../services/belm_hive_service.dart';

part 'belm_repository.g.dart';

@riverpod
Future<BelmRepository> belmRepository(Ref ref) async {
  final box = await ref.watch(belmBoxProvider.future);
  final service = BelmHiveService(box);
  return BelmRepository(service);
}

class BelmRepository {
  final BelmHiveService service;

  BelmRepository(this.service);

  List<BelmModel> getAllBelms() {
    return service.getAllBelms();
  }

  BelmModel? getBelmById(String id) {
    return service.getBelmById(id);
  }
  
  Future<void> addBelm(BelmModel belm) async {
    return service.addBelm(belm);
  }

  Future<void> updateBelm(BelmModel belm) async {
    return service.updateBelm(belm);
  }

  Future<void> deleteBelm(String id) async {
    return service.deleteBelm(id);
  }


}

