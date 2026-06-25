// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'enhance_screen.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$filterPreviewHash() => r'1ed9c830a8cdf79ac89eebe022675b38bb64333f';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [filterPreview].
@ProviderFor(filterPreview)
const filterPreviewProvider = FilterPreviewFamily();

/// See also [filterPreview].
class FilterPreviewFamily extends Family<AsyncValue<String>> {
  /// See also [filterPreview].
  const FilterPreviewFamily();

  /// See also [filterPreview].
  FilterPreviewProvider call(
    String imagePath,
    ImageFilter filter,
  ) {
    return FilterPreviewProvider(
      imagePath,
      filter,
    );
  }

  @override
  FilterPreviewProvider getProviderOverride(
    covariant FilterPreviewProvider provider,
  ) {
    return call(
      provider.imagePath,
      provider.filter,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'filterPreviewProvider';
}

/// See also [filterPreview].
class FilterPreviewProvider extends AutoDisposeFutureProvider<String> {
  /// See also [filterPreview].
  FilterPreviewProvider(
    String imagePath,
    ImageFilter filter,
  ) : this._internal(
          (ref) => filterPreview(
            ref as FilterPreviewRef,
            imagePath,
            filter,
          ),
          from: filterPreviewProvider,
          name: r'filterPreviewProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$filterPreviewHash,
          dependencies: FilterPreviewFamily._dependencies,
          allTransitiveDependencies:
              FilterPreviewFamily._allTransitiveDependencies,
          imagePath: imagePath,
          filter: filter,
        );

  FilterPreviewProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.imagePath,
    required this.filter,
  }) : super.internal();

  final String imagePath;
  final ImageFilter filter;

  @override
  Override overrideWith(
    FutureOr<String> Function(FilterPreviewRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: FilterPreviewProvider._internal(
        (ref) => create(ref as FilterPreviewRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        imagePath: imagePath,
        filter: filter,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<String> createElement() {
    return _FilterPreviewProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is FilterPreviewProvider &&
        other.imagePath == imagePath &&
        other.filter == filter;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, imagePath.hashCode);
    hash = _SystemHash.combine(hash, filter.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin FilterPreviewRef on AutoDisposeFutureProviderRef<String> {
  /// The parameter `imagePath` of this provider.
  String get imagePath;

  /// The parameter `filter` of this provider.
  ImageFilter get filter;
}

class _FilterPreviewProviderElement
    extends AutoDisposeFutureProviderElement<String> with FilterPreviewRef {
  _FilterPreviewProviderElement(super.provider);

  @override
  String get imagePath => (origin as FilterPreviewProvider).imagePath;
  @override
  ImageFilter get filter => (origin as FilterPreviewProvider).filter;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
