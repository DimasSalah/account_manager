import 'package:antam_manager/features/home/data/repository/belm_repository.dart';
import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/models/belm_model.dart';
import '../data/models/time_belm_model.dart';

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

  Future<void> addTimeBelm(String belmId, DateTime time) async {
    final repository = await ref.read(belmRepositoryProvider.future);
    final belm = repository.getBelmById(belmId);

    if (belm != null) {
      final newTime = TimeBelmModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        belmId: belmId,
        time: time,
      );
      final updatedTimeList = [...belm.timeBelmModel, newTime];
      final updatedBelm = belm.copyWith(timeBelmModel: updatedTimeList);
      await repository.updateBelm(updatedBelm);
      state = AsyncData(repository.getAllBelms());
    } else {
      throw Exception('Belm not found');
    }
  }

  Future<void> deleteTimeBelm(String belmId, String timeId) async {
    final repository = await ref.read(belmRepositoryProvider.future);
    final belm = repository.getBelmById(belmId);

    if (belm != null) {
      final updatedTimeList = belm.timeBelmModel
          .where((time) => time.id != timeId)
          .toList();
      final updatedBelm = belm.copyWith(timeBelmModel: updatedTimeList);
      await repository.updateBelm(updatedBelm);
      state = AsyncData(repository.getAllBelms());
    } else {
      throw Exception('Belm not found');
    }
  }
}

@riverpod
Future<BelmModel?> belmById(Ref ref, String id) async {
  final belmList = await ref.watch(belmListProvider.future);
  return belmList.where((belm) => belm.id == id).firstOrNull;
}

// Model untuk upcoming time
class UpcomingTime {
  final String belmId;
  final String belmName;
  final DateTime time;
  final TimeOfDay timeOfDay;

  UpcomingTime({
    required this.belmId,
    required this.belmName,
    required this.time,
    required this.timeOfDay,
  });
}

// Provider yang refresh setiap menit untuk trigger rebuild
@riverpod
Stream<int> currentMinuteTicker(Ref ref) {
  return Stream.periodic(const Duration(minutes: 1), (count) {
    final now = DateTime.now();
    return now.hour * 60 + now.minute;
  });
}

@riverpod
Future<List<UpcomingTime>> upcomingTimes(Ref ref) async {
  ref.watch(currentMinuteTickerProvider);

  final belmList = await ref.watch(belmListProvider.future);
  final now = DateTime.now();
  final currentTime = TimeOfDay.fromDateTime(now);

  final upcomingTimesList = <UpcomingTime>[];

  for (final belm in belmList) {
    for (final timeBelm in belm.timeBelmModel) {
      final timeOfDay = TimeOfDay.fromDateTime(timeBelm.time);

      final timeInMinutes = timeOfDay.hour * 60 + timeOfDay.minute;
      final currentInMinutes = currentTime.hour * 60 + currentTime.minute;

      if (timeInMinutes > currentInMinutes) {
        final todayTime = DateTime(
          now.year,
          now.month,
          now.day,
          timeOfDay.hour,
          timeOfDay.minute,
        );

        upcomingTimesList.add(
          UpcomingTime(
            belmId: belm.id,
            belmName: belm.name,
            time: todayTime,
            timeOfDay: timeOfDay,
          ),
        );
      }
    }
  }

  upcomingTimesList.sort((a, b) {
    final aMinutes = a.timeOfDay.hour * 60 + a.timeOfDay.minute;
    final bMinutes = b.timeOfDay.hour * 60 + b.timeOfDay.minute;
    return aMinutes.compareTo(bMinutes);
  });

  return upcomingTimesList;
}
