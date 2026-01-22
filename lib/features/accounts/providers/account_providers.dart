import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/models/account_model.dart';
import '../data/models/account_success_model.dart';
import '../data/repository/account_repository.dart';

part 'account_providers.g.dart';

@riverpod
class AccountProviders extends _$AccountProviders {
  @override
  Future<List<AccountModel>> build(String belmId) async {
    final repository = await ref.watch(accountRepositoryProvider.future);
    return repository.getAccountByBelmId(belmId);
  }

  Future<void> addAccount(
    String belmId,
    String name,
    String email,
    int? noHp,
    String password,
  ) async {
    final repository = await ref.read(accountRepositoryProvider.future);
    final newAccount = AccountModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      belmId: belmId,
      name: name,
      email: email,
      noHp: noHp,
      password: password,
      success: [],
    );
    await repository.addAccount(newAccount);
    state = AsyncData(repository.getAccountByBelmId(belmId));
  }

  Future<void> updateAccount(
    String id,
    String name,
    String email,
    int? noHp,
    String password,
  ) async {
    final repository = await ref.read(accountRepositoryProvider.future);
    final account = repository.getAccountById(id);
    if (account != null) {
      final updateAccount = account.copyWith(
        name: name,
        email: email,
        noHp: noHp,
        password: password,
      );
      await repository.updateAccount(updateAccount);
      state = AsyncData(repository.getAccountByBelmId(account.belmId));
    } else {
      throw Exception('Account not found');
    }
  }

  Future<void> deleteAccount(String id) async {
    final repository = await ref.read(accountRepositoryProvider.future);
    final account = repository.getAccountById(id);
    if (account != null) {
      final belmId = account.belmId;
      await repository.deleteAccount(id);
      state = AsyncData(repository.getAccountByBelmId(belmId));
    }
  }

  Future<void> addSuccess(String id, DateTime date) async {
    final repository = await ref.read(accountRepositoryProvider.future);
    final account = repository.getAccountById(id);
    if (account != null) {
      final updateAccount = account.copyWith(
        success: [
          ...account.success,
          AccountSuccessModel(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            belmId: account.belmId,
            accountId: id,
            date: date.toString(),
            success: true,
          ),
        ],
      );
      await repository.updateAccount(updateAccount);
      state = AsyncData(repository.getAccountByBelmId(account.belmId));
    } else {
      throw Exception('Account not found');
    }
  }
}

@riverpod
Future<AccountModel?> accountById(Ref ref, String id) async {
  final repository = await ref.watch(accountRepositoryProvider.future);
  return repository.getAccountById(id);
}
