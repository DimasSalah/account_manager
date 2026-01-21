import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/hive_providers.dart';
import '../models/account_model.dart';
import '../services/account_hive_service.dart';

part 'account_repository.g.dart';

@riverpod
Future<AccountRepository> accountRepository(Ref ref) async {
  final box = await ref.watch(accountBoxProvider.future);
  final service = AccountHiveService(box);
  return AccountRepository(service);
}

class AccountRepository {
  final AccountHiveService service;

  AccountRepository(this.service);

  List<AccountModel> getAccountByBelmId(String belmId) {
    return service.getAccountByBelmId(belmId);
  }

  AccountModel? getAccountById(String id) {
    return service.getAccountById(id);
  }

  Future<void> addAccount(AccountModel account) async {
    return service.addAccount(account);
  }

  Future<void> updateAccount(AccountModel account) async {
    return service.updateAccount(account);
  }

  Future<void> deleteAccount(String id) async {
    return service.deleteAccount(id);
  }
}
