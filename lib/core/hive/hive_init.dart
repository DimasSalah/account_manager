import 'package:antam_manager/features/accounts/data/models/account_success_model.dart';
import 'package:antam_manager/features/home/data/models/time_belm_model.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../features/accounts/data/models/account_model.dart';
import '../../features/home/data/models/belm_model.dart';

Future<void> initHive() async {
  await Hive.initFlutter();

  Hive.registerAdapter(BelmModelAdapter());
  Hive.registerAdapter(AccountModelAdapter());
  Hive.registerAdapter(TimeBelmModelAdapter());
  Hive.registerAdapter(AccountSuccessModelAdapter());

  await Hive.openBox<BelmModel>('belms');
  await Hive.openBox<AccountModel>('accounts');
}
