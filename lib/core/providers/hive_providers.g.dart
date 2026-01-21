// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(belmBox)
final belmBoxProvider = BelmBoxProvider._();

final class BelmBoxProvider
    extends
        $FunctionalProvider<
          AsyncValue<Box<BelmModel>>,
          Box<BelmModel>,
          FutureOr<Box<BelmModel>>
        >
    with $FutureModifier<Box<BelmModel>>, $FutureProvider<Box<BelmModel>> {
  BelmBoxProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'belmBoxProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$belmBoxHash();

  @$internal
  @override
  $FutureProviderElement<Box<BelmModel>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Box<BelmModel>> create(Ref ref) {
    return belmBox(ref);
  }
}

String _$belmBoxHash() => r'6973c455dd0cd2308a2f3fdaa5a127cfc1c450b9';

@ProviderFor(accountBox)
final accountBoxProvider = AccountBoxProvider._();

final class AccountBoxProvider
    extends
        $FunctionalProvider<
          AsyncValue<Box<AccountModel>>,
          Box<AccountModel>,
          FutureOr<Box<AccountModel>>
        >
    with
        $FutureModifier<Box<AccountModel>>,
        $FutureProvider<Box<AccountModel>> {
  AccountBoxProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'accountBoxProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$accountBoxHash();

  @$internal
  @override
  $FutureProviderElement<Box<AccountModel>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Box<AccountModel>> create(Ref ref) {
    return accountBox(ref);
  }
}

String _$accountBoxHash() => r'280cb6bf338bc68b5692e55a19e4102f51003f54';
