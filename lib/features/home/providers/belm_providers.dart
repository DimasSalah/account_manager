import 'package:antam_manager/features/home/data/repository/belm_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/models/belm_model.dart';

part 'belm_providers.g.dart';

@riverpod
class BelmList extends _$BelmList {
  @override
  Future<List<BelmModel>> build() async {
    final repository = await ref.watch(belmRepositoryProvider.future);
    return repository.getAllBelms();
  }

  Future<void> addBelm(String name) async {
    final repository = await ref.read(belmRepositoryProvider.future);
    final newBelm = BelmModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
    );
    await repository.addBelm(newBelm);
    state = AsyncData(repository.getAllBelms());
  }

  Future<void> updateBelm(String id, String name) async {
    final repository = await ref.read(belmRepositoryProvider.future);
    final belm = repository.getBelmById(id);

    if (belm != null) {
      final updateBelm = belm.copyWith(name: name);
      await repository.updateBelm(updateBelm);
      state = AsyncData(repository.getAllBelms());
    } else {
      throw Exception('Belm not found');
    }
  }

  Future<void> deleteBelm(String id) async {
    final repository = await ref.read(belmRepositoryProvider.future);
    await repository.deleteBelm(id);
    state = AsyncData(repository.getAllBelms());
  }
}

@riverpod
Future<BelmModel?> belmById(Ref ref, String id) async {
  final repository = await ref.watch(belmRepositoryProvider.future);
  return repository.getBelmById(id);
}
