import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/models/account_model.dart';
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
    String password,
  ) async {
    final repository = await ref.read(accountRepositoryProvider.future);
    final newAccount = AccountModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      belmId: belmId,
      name: name,
      email: email,
      password: password,
      success: 0,
    );
    await repository.addAccount(newAccount);
    state = AsyncData(repository.getAccountByBelmId(belmId));
  }

  Future<void> updateAccount(
    String id,
    String name,
    String email,
    String password,
  ) async {
    final repository = await ref.read(accountRepositoryProvider.future);
    final account = repository.getAccountById(id);
    if (account != null) {
      final updateAccount = account.copyWith(
        name: name,
        email: email,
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

  Future<void> incrementSuccess(String id) async {
    final repository = await ref.read(accountRepositoryProvider.future);
    final account = repository.getAccountById(id);
    if (account != null) {
      final updateAccount = account.copyWith(success: account.success + 1);
      await repository.updateAccount(updateAccount);
      state = AsyncData(repository.getAccountByBelmId(account.belmId));
    }
  }
}

@riverpod
Future<AccountModel?> accountById(Ref ref, String id) async {
  final repository = await ref.watch(accountRepositoryProvider.future);
  return repository.getAccountById(id);
}
