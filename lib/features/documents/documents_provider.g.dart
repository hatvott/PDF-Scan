// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'documents_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$documentRepositoryHash() =>
    r'8d7021f9b29d1652d050c334dc52d3dc96a09811';

/// See also [documentRepository].
@ProviderFor(documentRepository)
final documentRepositoryProvider =
    AutoDisposeProvider<DocumentRepository>.internal(
  documentRepository,
  name: r'documentRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$documentRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef DocumentRepositoryRef = AutoDisposeProviderRef<DocumentRepository>;
String _$documentsHash() => r'757cb2c11d3eba2bee73b947be060ca1a3831fc2';

/// See also [documents].
@ProviderFor(documents)
final documentsProvider = AutoDisposeStreamProvider<List<Document>>.internal(
  documents,
  name: r'documentsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$documentsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef DocumentsRef = AutoDisposeStreamProviderRef<List<Document>>;
String _$documentsSortHash() => r'28422b33a774565410856210522cb66ae5a918dd';

/// See also [DocumentsSort].
@ProviderFor(DocumentsSort)
final documentsSortProvider =
    AutoDisposeNotifierProvider<DocumentsSort, SortOrder>.internal(
  DocumentsSort.new,
  name: r'documentsSortProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$documentsSortHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$DocumentsSort = AutoDisposeNotifier<SortOrder>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
