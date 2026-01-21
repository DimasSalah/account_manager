import 'package:antam_manager/features/home/data/models/belm_model.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';


import '../../features/accounts/data/models/account_model.dart';

part 'hive_providers.g.dart';

@riverpod
Future<Box<BelmModel>> belmBox(Ref ref) async {
  if (!Hive.isBoxOpen('belms')) {
    return await Hive.openBox<BelmModel>('belms');
  }
  return Hive.box<BelmModel>('belms');
}

@riverpod
Future<Box<AccountModel>> accountBox(Ref ref) async {
  if (!Hive.isBoxOpen('accounts')) {
    return await Hive.openBox<AccountModel>('accounts');
  }
  return Hive.box<AccountModel>('accounts');
}
