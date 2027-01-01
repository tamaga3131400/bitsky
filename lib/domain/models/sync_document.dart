import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

/// Ein Eintrag im Abgleich. Ist [value] `null`, wurde er gelöscht.
@immutable
class SyncRecord {
  const new(this.changed, this.value);

  /// Zeitpunkt der letzten Änderung in Millisekunden. `0` ist älter als alles.
  final int changed;
  final Object? value;

  /// Ob dieser Eintrag gegen [other] gewinnt. Auch bei gleicher Zeit kommen so
  /// alle Geräte zum selben Ergebnis.
  bool wins(SyncRecord other) => changed != other.changed
      ? changed > other.changed
      : jsonEncode(value).compareTo(jsonEncode(other.value)) > 0;

  @override
  bool operator ==(Object other) =>
      other is SyncRecord &&
      changed == other.changed &&
      const DeepCollectionEquality().equals(value, other.value);

  @override
  int get hashCode =>
      Object.hash(changed, const DeepCollectionEquality().hash(value));

  @override
  String toString() => 'SyncRecord($changed, ***)';
}

/// Die Datei wurde von einer neueren App geschrieben.
class SyncVersionException implements Exception {
  const new();
}

/// Was alle Geräte gemeinsam haben, jeder Eintrag mit eigenem Zeitstempel.
@immutable
class SyncDocument {
  const new(this.records);

  /// Wirft [SyncVersionException] oder [FormatException].
  factory parse(String text) {
    final json = jsonDecode(text);
    if (json case {
      'version': final int version,
      'records': final Map<String, dynamic> records,
    }) {
      if (version > _version) throw const SyncVersionException();
      return SyncDocument({
        for (final MapEntry(:key, :value) in records.entries)
          key: switch (value) {
            [final int changed, final value] => SyncRecord(changed, value),
            _ => throw const FormatException('Eintrag'),
          },
      });
    }
    throw const FormatException('Abgleich');
  }

  static const _version = 1;

  final Map<String, SyncRecord> records;

  /// Vereint beide Stände. Je Eintrag gilt die neuere Änderung.
  SyncDocument merge(SyncDocument other) {
    final merged = {...records};
    for (final MapEntry(:key, value: record) in other.records.entries) {
      final mine = merged[key];
      if (mine == null || record.wins(mine)) merged[key] = record;
    }
    return SyncDocument(merged);
  }

  String encode() => jsonEncode({
    'version': _version,
    'records': {
      for (final MapEntry(:key, :value) in records.entries)
        key: [value.changed, value.value],
    },
  });

  @override
  bool operator ==(Object other) =>
      other is SyncDocument &&
      const MapEquality<String, SyncRecord>().equals(records, other.records);

  @override
  int get hashCode => const MapEquality<String, SyncRecord>().hash(records);

  @override
  String toString() => 'SyncDocument(${records.length} Einträge)';
}
