import 'dart:io';

import 'package:bitsky/data/services/device_files.dart';
import 'package:bitsky/domain/models/sync_document.dart';
import 'package:bitsky/l10n/app_localizations.dart';
import 'package:bitsky/ui/core/secret_dialog.dart';
import 'package:bitsky/ui/sync/sync_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Datei wählen, Hauptpasswort eingeben, übernehmen. So kommt auch ein neues
/// Gerät an alles, samt den Speicherorten für den Abgleich.
Future<void> openBackup(BuildContext context, WidgetRef ref) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final viewModel = ref.read(syncViewModelProvider.notifier);
  void say(String text) =>
      messenger.showSnackBar(SnackBar(content: Text(text)));

  final paths = await ref.read(deviceFilesProvider).pickFiles();
  if (paths.isEmpty) return;
  final file = await File(paths.first).readAsBytes();
  if (!await viewModel.isBackup(file)) return say(l10n.backupInvalid);
  if (!context.mounted) return;

  String? result;
  await showDialog<void>(
    context: context,
    builder: (context) => SecretDialog(
      title: l10n.backupOpen,
      label: l10n.backupPassword,
      wrongText: l10n.backupWrong,
      action: l10n.open,
      onSubmit: (password) async {
        try {
          final ok = await viewModel.restoreBackup(file, password);
          if (ok) result = l10n.backupDone;
          return ok;
        } on SyncVersionException {
          result = l10n.syncNewerApp;
          return true;
        }
      },
    ),
  );
  if (result case final result?) say(result);
}
