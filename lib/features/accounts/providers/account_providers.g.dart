// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AccountProviders)
final accountProvidersProvider = AccountProvidersFamily._();

final class AccountProvidersProvider
    extends $AsyncNotifierProvider<AccountProviders, List<AccountModel>> {
  AccountProvidersProvider._({
    required AccountProvidersFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'accountProvidersProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$accountProvidersHash();

  @override
  String toString() {
    return r'accountProvidersProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  AccountProviders create() => AccountProviders();

  @override
  bool operator ==(Object other) {
    return other is AccountProvidersProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$accountProvidersHash() => r'e4353822cb545eefc26b45f9c79d0860eb720f43';

final class AccountProvidersFamily extends $Family
    with
        $ClassFamilyOverride<
          AccountProviders,
          AsyncValue<List<AccountModel>>,
          List<AccountModel>,
          FutureOr<List<AccountModel>>,
          String
        > {
  AccountProvidersFamily._()
    : super(
        retry: null,
        name: r'accountProvidersProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AccountProvidersProvider call(String belmId) =>
      AccountProvidersProvider._(argument: belmId, from: this);

  @override
  String toString() => r'accountProvidersProvider';
}

abstract class _$AccountProviders extends $AsyncNotifier<List<AccountModel>> {
  late final _$args = ref.$arg as String;
  String get belmId => _$args;

  FutureOr<List<AccountModel>> build(String belmId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<AccountModel>>, List<AccountModel>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<AccountModel>>, List<AccountModel>>,
              AsyncValue<List<AccountModel>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(accountById)
final accountByIdProvider = AccountByIdFamily._();

final class AccountByIdProvider
    extends
        $FunctionalProvider<
          AsyncValue<AccountModel?>,
          AccountModel?,
          FutureOr<AccountModel?>
        >
    with $FutureModifier<AccountModel?>, $FutureProvider<AccountModel?> {
  AccountByIdProvider._({
    required AccountByIdFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'accountByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$accountByIdHash();

  @override
  String toString() {
    return r'accountByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<AccountModel?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<AccountModel?> create(Ref ref) {
    final argument = this.argument as String;
    return accountById(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AccountByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$accountByIdHash() => r'edb87632059b7c572b5c322641a61ba8fdad3508';

final class AccountByIdFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<AccountModel?>, String> {
  AccountByIdFamily._()
    : super(
        retry: null,
        name: r'accountByIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AccountByIdProvider call(String id) =>
      AccountByIdProvider._(argument: id, from: this);

  @override
  String toString() => r'accountByIdProvider';
}
