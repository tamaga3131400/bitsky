import 'package:bitsky/l10n/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Fest auf den Stand, dessen Quellcode geprüft wurde: Das Programm sieht alle
/// Zugangsdaten aus Termius. Python 3.12, weil es dafür alle Bausteine fertig
/// gebaut gibt.
///
/// Den Schlüssel liest `security` selbst aus: Fragt `termius-export` danach,
/// bricht es nach 15 Sekunden ab, zu kurz zum Eintippen eines Passworts.
const _command =
    'uvx --python 3.12 --from '
    'git+https://github.com/y01and3/termius-export'
    '@deeb98bbaa42726feedc5d271353f49a4886f97e '
    'termius-export --out ~/termius-export --local-key-file '
    '<(security find-generic-password -s Termius -a localKey -w)';

/// Erklärt den Weg aus Termius heraus. `true` heißt: Ordner jetzt wählen.
Future<bool> showTermiusHelp(BuildContext context) async =>
    await showDialog<bool>(
      context: context,
      builder: (_) => const _TermiusHelp(),
    ) ??
    false;

class _TermiusHelp extends StatefulWidget {
  const new();

  @override
  State<_TermiusHelp> createState() => _TermiusHelpState();
}

class _TermiusHelpState extends State<_TermiusHelp> {
  bool _copied = false;

  Future<void> _copy() async {
    await Clipboard.setData(const ClipboardData(text: _command));
    if (mounted) setState(() => _copied = true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    Widget step(int number, String text) => Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        CircleAvatar(
          radius: 12,
          backgroundColor: colors.primaryContainer,
          foregroundColor: colors.onPrimaryContainer,
          child: Text('$number', style: const TextStyle(fontSize: 12)),
        ),
        Expanded(child: Text(text)),
      ],
    );
    return AlertDialog(
      title: const Text('Termius'),
      scrollable: true,
      content: SizedBox(
        width: 460,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 14,
          children: [
            Text(l10n.importTermiusHelp),
            step(1, l10n.importTermiusStep1),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: colors.surfaceContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const SelectableText(
                _command,
                style: TextStyle(fontFamily: 'monospace', fontSize: 12),
              ),
            ),
            OutlinedButton.icon(
              icon: Icon(_copied ? Icons.check : Icons.copy),
              label: Text(l10n.copyCommand),
              onPressed: _copy,
            ),
            step(2, l10n.importTermiusStep2),
            step(3, l10n.importTermiusStep3),
            Text(
              l10n.importTermiusWarning,
              style: TextStyle(color: colors.error),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(l10n.chooseFolder),
        ),
      ],
    );
  }
}
