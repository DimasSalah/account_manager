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

String _$belmListHash() => r'ac49766bca9ce2b630b9e50b139829107192f116';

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

String _$belmByIdHash() => r'df9378e39891077512a04ff821308e7964957697';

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

@ProviderFor(currentMinuteTicker)
final currentMinuteTickerProvider = CurrentMinuteTickerProvider._();

final class CurrentMinuteTickerProvider
    extends $FunctionalProvider<AsyncValue<int>, int, Stream<int>>
    with $FutureModifier<int>, $StreamProvider<int> {
  CurrentMinuteTickerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentMinuteTickerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentMinuteTickerHash();

  @$internal
  @override
  $StreamProviderElement<int> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<int> create(Ref ref) {
    return currentMinuteTicker(ref);
  }
}

String _$currentMinuteTickerHash() =>
    r'b5958dbde9a900f178c232258bc7785d296b3578';

@ProviderFor(upcomingTimes)
final upcomingTimesProvider = UpcomingTimesProvider._();

final class UpcomingTimesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<UpcomingTime>>,
          List<UpcomingTime>,
          FutureOr<List<UpcomingTime>>
        >
    with
        $FutureModifier<List<UpcomingTime>>,
        $FutureProvider<List<UpcomingTime>> {
  UpcomingTimesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'upcomingTimesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$upcomingTimesHash();

  @$internal
  @override
  $FutureProviderElement<List<UpcomingTime>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<UpcomingTime>> create(Ref ref) {
    return upcomingTimes(ref);
  }
}

String _$upcomingTimesHash() => r'1c0eaf6c0ee11a81f8f649f4c02be33251a4544f';
