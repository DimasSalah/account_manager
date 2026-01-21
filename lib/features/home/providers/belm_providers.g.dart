// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'belm_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(BelmList)
final belmListProvider = BelmListProvider._();

final class BelmListProvider
    extends $AsyncNotifierProvider<BelmList, List<BelmModel>> {
  BelmListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'belmListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$belmListHash();

  @$internal
  @override
  BelmList create() => BelmList();
}

String _$belmListHash() => r'109954088f9411c5c8595773e00f3d0800914ac0';

abstract class _$BelmList extends $AsyncNotifier<List<BelmModel>> {
  FutureOr<List<BelmModel>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<BelmModel>>, List<BelmModel>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<BelmModel>>, List<BelmModel>>,
              AsyncValue<List<BelmModel>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(belmById)
final belmByIdProvider = BelmByIdFamily._();

final class BelmByIdProvider
    extends
        $FunctionalProvider<
          AsyncValue<BelmModel?>,
          BelmModel?,
          FutureOr<BelmModel?>
        >
    with $FutureModifier<BelmModel?>, $FutureProvider<BelmModel?> {
  BelmByIdProvider._({
    required BelmByIdFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'belmByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$belmByIdHash();

  @override
  String toString() {
    return r'belmByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<BelmModel?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<BelmModel?> create(Ref ref) {
    final argument = this.argument as String;
    return belmById(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is BelmByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$belmByIdHash() => r'e839f67afe44271fc501d8d754637ef80098406b';

final class BelmByIdFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<BelmModel?>, String> {
  BelmByIdFamily._()
    : super(
        retry: null,
        name: r'belmByIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  BelmByIdProvider call(String id) =>
      BelmByIdProvider._(argument: id, from: this);

  @override
  String toString() => r'belmByIdProvider';
}
