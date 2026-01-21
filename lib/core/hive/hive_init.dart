import 'package:hive_flutter/hive_flutter.dart';

import '../../features/accounts/data/models/account_model.dart';
import '../../features/home/data/models/belm_model.dart';

Future<void> initHive() async {
  await Hive.initFlutter();


  Hive.registerAdapter(BelmModelAdapter());
  Hive.registerAdapter(AccountModelAdapter());

  await Hive.openBox<BelmModel>('belms');
  await Hive.openBox<AccountModel>('accounts');
}
