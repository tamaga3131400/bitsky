// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'import_files.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(importFilePicker)
final importFilePickerProvider = ImportFilePickerProvider._();

final class ImportFilePickerProvider
    extends
        $FunctionalProvider<
          ImportFilePicker,
          ImportFilePicker,
          ImportFilePicker
        >
    with $Provider<ImportFilePicker> {
  ImportFilePickerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'importFilePickerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$importFilePickerHash();

  @$internal
  @override
  $ProviderElement<ImportFilePicker> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ImportFilePicker create(Ref ref) {
    return importFilePicker(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ImportFilePicker value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ImportFilePicker>(value),
    );
  }
}

String _$importFilePickerHash() => r'190ea3e804824192fe509592f8caca607b63ee52';
