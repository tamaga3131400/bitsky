import 'dart:io';
import 'dart:isolate';

import 'package:bitsky/data/importers/command_profiles_importer.dart';
import 'package:bitsky/data/importers/csv_importer.dart';
import 'package:bitsky/data/importers/detect.dart';
import 'package:bitsky/data/importers/electerm_importer.dart';
import 'package:bitsky/data/importers/file_zilla_importer.dart';
import 'package:bitsky/data/importers/import_result.dart';
import 'package:bitsky/data/importers/m_remote_ng_importer.dart';
import 'package:bitsky/data/importers/moba_xterm_importer.dart';
import 'package:bitsky/data/importers/openssh_importer.dart';
import 'package:bitsky/data/importers/putty_importer.dart';
import 'package:bitsky/data/importers/remmina_importer.dart';
import 'package:bitsky/data/importers/secure_crt_importer.dart';
import 'package:bitsky/data/importers/tabby_importer.dart';
import 'package:bitsky/data/importers/termius_importer.dart';
import 'package:bitsky/data/importers/win_scp_importer.dart';
import 'package:bitsky/data/importers/xshell_importer.dart';
import 'package:bitsky/data/repositories/vault_repository.dart';
import 'package:bitsky/data/services/import_files.dart';
import 'package:bitsky/domain/models/server.dart';
import 'package:bitsky/domain/models/server_login.dart';
import 'package:bitsky/domain/models/ssh_key.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'import_view_model.freezed.dart';
part 'import_view_model.g.dart';

@freezed
sealed class ImportState with _$ImportState {
  /// [failed] heißt: Mit der letzten Auswahl war nichts anzufangen.
  const factory choosing({@Default(false) bool failed}) = ImportChoosing;
  const factory reading() = ImportReading;
  const factory preview({
    required ImportResult result,

    /// Positionen in [ImportResult.servers].
    required Set<int> selected,

    /// Diese Server gibt es in der App schon. Sie werden nie doppelt angelegt,
    /// bekommen aber auf Wunsch, was ihnen fehlt.
    required Set<int> existing,

    /// Der Teil davon, dem nichts fehlt. Wer ihn anhakt, ersetzt die
    /// Anmeldung.
    required Set<int> replacing,

    /// Ob auch die Schlüssel ohne Server übernommen werden.
    @Default(true) bool withLooseKeys,
  }) = ImportPreview;
}

@riverpod
class ImportViewModel extends _$ImportViewModel {
  ImportSource? _source;
  ImportFiles _files = const {};
  String? _vaultPassword;
  Map<CsvField, int>? _columns;

  @override
  ImportState build() => const ImportState.choosing();

  /// Mit [source] `null` wird das Programm am Inhalt erkannt.
  Future<void> choose(ImportSource? source) async {
    final files = await ref.read(importFilePickerProvider).pick(source);
    if (files == null || !ref.mounted) return;
    state = const ImportState.reading();
    _source = source ?? detectSource(files);
    _files = files;
    _vaultPassword = null;
    _columns = null;
    try {
      await _read();
    } on ImportException {
      if (ref.mounted) state = const ImportState.choosing(failed: true);
    }
  }

  void back() => state = const ImportState.choosing();

  /// Gibt `false` zurück, wenn das Passwort falsch ist.
  Future<bool> openVault(String password) async {
    final before = _vaultPassword;
    _vaultPassword = password;
    try {
      await _read();
      return true;
    } on ImportPasswordException {
      _vaultPassword = before;
      return false;
    }
  }

  /// Ergänzt Schlüsseldateien, die in der ersten Auswahl fehlten.
  Future<void> addKeyFiles() async {
    final keys = await ref.read(importFilePickerProvider).pickKeys();
    if (keys == null || !ref.mounted) return;
    // Die zuerst gewählten Dateien gehen bei gleichem Namen vor.
    _files = {...keys, ..._files};
    await _read();
  }

  /// Legt fest, was in den Spalten einer Tabelle steht.
  Future<void> setColumns(Map<CsvField, int> columns) async {
    _columns = columns;
    await _read();
  }

  void toggle(int index) {
    final current = state;
    if (current is! ImportPreview) return;
    final servers = current.result.servers;
    // Ohne seinen Sprungserver ist ein Server nicht zu erreichen. Deshalb
    // kommt der mit, und ohne ihn fallen auch die Server dahinter weg.
    final selected = current.selected.contains(index)
        ? current.selected.difference({
            index,
            if (!current.existing.contains(index))
              for (final other in current.selected)
                if (_jumpsOf(servers, other).contains(index)) other,
          })
        : {
            ...current.selected,
            index,
            for (final jump in _jumpsOf(servers, index))
              if (!current.existing.contains(jump)) jump,
          };
    state = current.copyWith(selected: selected);
  }

  /// Positionen der Sprungserver auf dem Weg zum Server an Stelle [index].
  static Set<int> _jumpsOf(List<ImportedServer> servers, int index) {
    final jumps = <int>{};
    var id = servers[index].server.jumpId;
    while (id != null) {
      final jump = servers.indexWhere((s) => s.server.id == id);
      if (jump < 0 || !jumps.add(jump)) break;
      id = servers[jump].server.jumpId;
    }
    return jumps;
  }

  void toggleLooseKeys() {
    final current = state;
    if (current is! ImportPreview) return;
    state = current.copyWith(withLooseKeys: !current.withLooseKeys);
  }

  /// Übernimmt die ausgewählten Server und gibt ihre Anzahl zurück.
  Future<int> confirm() async {
    final current = state;
    if (current is! ImportPreview) return 0;
    final chosen = [
      for (final (index, server) in current.result.servers.indexed)
        if (current.selected.contains(index))
          (item: server, replaces: current.replacing.contains(index)),
    ];
    final vault = await ref.read(vaultRepositoryProvider.future);
    final keyByPem = {for (final key in vault.keys) key.pem: key};
    final newKeys = <SshKey>[];
    SshKey store(SshKey key) => keyByPem.putIfAbsent(key.pem, () {
      newKeys.add(key);
      return key;
    });
    final servers = <Server>[];
    final logins = <String, ServerLogin>{};
    // Unter welcher ID ein Server aus dem Import in der App steht. Derselbe
    // Server kann im Import mehrmals vorkommen.
    final ids = {
      for (final ImportedServer(:server) in current.result.servers)
        server.id: ?[
          ...vault.servers,
          for (final choice in chosen) choice.item.server,
        ].where(server.sameTarget).firstOrNull?.id,
    };
    for (final (:item, :replaces) in chosen) {
      final ImportedServer(:server, :password, :key) = item;
      final known = vault.servers.where(server.sameTarget).firstOrNull;
      final jumpId = ids[server.jumpId];
      if (known == null) {
        servers.add(server.copyWith(jumpId: jumpId));
      } else if (!replaces) {
        servers.add(
          known.copyWith(
            jumpId: known.jumpId ?? (jumpId == known.id ? null : jumpId),
            ports: known.ports.isEmpty ? server.ports : known.ports,
          ),
        );
      }
      final id = (known ?? server).id;
      if (!replaces && vault.logins.containsKey(id)) continue;
      if (key != null) {
        logins[id] = ServerLogin.key(store(key).id);
      } else if (password != null) {
        logins[id] = ServerLogin.password(password);
      }
    }
    if (current.withLooseKeys) current.result.looseKeys.forEach(store);
    await ref
        .read(vaultRepositoryProvider.notifier)
        .addAll(
          servers: servers,
          keys: newKeys,
          logins: logins,
          hostKeys: [
            for (final key in current.result.hostKeys)
              if (chosen.any(
                (c) => key.isFor(c.item.server.host, c.item.server.port),
              ))
                key,
          ],
        );
    return chosen.length;
  }

  Future<void> _read() async {
    final source = _source;
    if (source == null) throw const ImportException();
    final result = await _parse(source, _files, _vaultPassword, _columns);
    final vault = await ref.read(vaultRepositoryProvider.future);
    if (!ref.mounted) return;

    final previous = state;
    final existing = <int>{};
    final replacing = <int>{};
    final completing = <int>{};
    for (final (index, item) in result.servers.indexed) {
      final known = vault.servers.where(item.server.sameTarget).firstOrNull;
      if (known == null) continue;
      existing.add(index);
      final addsLogin = item.hasLogin && !vault.logins.containsKey(known.id);
      final addsJump = item.server.jumpId != null && known.jumpId == null;
      final addsPorts = item.server.ports.isNotEmpty && known.ports.isEmpty;
      if (addsLogin || addsJump || addsPorts) {
        completing.add(index);
      } else if (vault.logins.containsKey(known.id)) {
        replacing.add(index);
      }
    }
    state = ImportState.preview(
      result: result,
      existing: existing,
      replacing: replacing,
      withLooseKeys: previous is! ImportPreview || previous.withLooseKeys,
      // Nach dem Öffnen des Tresors bleiben die Häkchen, wie sie waren.
      selected:
          previous is ImportPreview &&
              previous.result.servers.length == result.servers.length
          ? previous.selected
          : {
              for (final (index, item) in result.servers.indexed)
                if ((!existing.contains(index) || completing.contains(index)) &&
                    !_isRepeated(result.servers, index, item.server))
                  index,
            },
    );
  }

  static bool _isRepeated(List<ImportedServer> all, int index, Server server) =>
      all.take(index).any((earlier) => earlier.server.sameTarget(server));

  // Eigene Funktion, damit der Isolate nur diese Werte erhält. Das Öffnen des
  // Tresors rechnet spürbar lange.
  static Future<ImportResult> _parse(
    ImportSource source,
    ImportFiles files,
    String? vaultPassword,
    Map<CsvField, int>? columns,
  ) {
    final user = Platform.environment['USER'];
    return Isolate.run(
      () => switch (source) {
        ImportSource.termius => importTermius(files, defaultUser: user),
        ImportSource.tabby => importTabby(files, vaultPassword: vaultPassword),
        ImportSource.openSsh => importOpenSsh(files, defaultUser: user),
        ImportSource.putty => importPutty(files, defaultUser: user),
        ImportSource.mobaXterm => importMobaXterm(files, defaultUser: user),
        ImportSource.winScp => importWinScp(files, defaultUser: user),
        ImportSource.fileZilla => importFileZilla(files, defaultUser: user),
        ImportSource.mRemoteNg => importMRemoteNg(files, defaultUser: user),
        ImportSource.secureCrt => importSecureCrt(files, defaultUser: user),
        ImportSource.xshell => importXshell(files, defaultUser: user),
        ImportSource.remmina => importRemmina(files, defaultUser: user),
        ImportSource.electerm => importElecterm(files, defaultUser: user),
        ImportSource.iTerm => importITerm(files, defaultUser: user),
        ImportSource.windowsTerminal => importWindowsTerminal(
          files,
          defaultUser: user,
        ),
        ImportSource.csv => importCsv(
          files,
          defaultUser: user,
          columns: columns,
        ),
      },
    );
  }
}
