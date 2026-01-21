import 'package:antam_manager/features/accounts/data/models/account_model.dart';
import 'package:hive/hive.dart';

class AccountHiveService {
  final Box<AccountModel> box;

  AccountHiveService(this.box);

  List<AccountModel> getAccountByBelmId(String belmId) {
    return box.values.where((account) => account.belmId == belmId).toList();
  }

  AccountModel? getAccountById(String id) {
    return box.get(id);
  }

  Future<void> addAccount(AccountModel account) async {
    await box.put(account.id, account);
  }

  Future<void> updateAccount(AccountModel account) async {
    await box.put(account.id, account);
  }

  Future<void> deleteAccount(String id) async {
    await box.delete(id);
  }
}