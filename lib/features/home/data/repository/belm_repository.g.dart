// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'belm_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(belmRepository)
final belmRepositoryProvider = BelmRepositoryProvider._();

final class BelmRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<BelmRepository>,
          BelmRepository,
          FutureOr<BelmRepository>
        >
    with $FutureModifier<BelmRepository>, $FutureProvider<BelmRepository> {
  BelmRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'belmRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$belmRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<BelmRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<BelmRepository> create(Ref ref) {
    return belmRepository(ref);
  }
}

String _$belmRepositoryHash() => r'6727bcaecb1b94181259d6799a04e278a7cd588b';
