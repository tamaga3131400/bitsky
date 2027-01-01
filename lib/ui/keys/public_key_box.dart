import 'package:bitsky/data/services/ssh_keys.dart';
import 'package:bitsky/l10n/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Zeigt den öffentlichen Schlüssel und wie er auf den Server kommt.
class PublicKeyBox extends StatefulWidget {
  const new({required this.publicKey, super.key});

  final String publicKey;

  @override
  State<PublicKeyBox> createState() => _PublicKeyBoxState();
}

class _PublicKeyBoxState extends State<PublicKeyBox> {
  String? _copied;

  Future<void> _copy(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (mounted) setState(() => _copied = text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final command = installCommand(widget.publicKey);
    Icon icon(String text) => Icon(_copied == text ? Icons.check : Icons.copy);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        Text(l10n.publicKeyHint),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: SelectableText(
            widget.publicKey,
            style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
          ),
        ),
        FilledButton.icon(
          icon: icon(command),
          label: Text(l10n.publicKeyCopyCommand),
          onPressed: () => _copy(command),
        ),
        OutlinedButton.icon(
          icon: icon(widget.publicKey),
          label: Text(l10n.publicKeyCopy),
          onPressed: () => _copy(widget.publicKey),
        ),
      ],
    );
  }
}

Future<void> showPublicKeyDialog(
  BuildContext context, {
  required String title,
  required String publicKey,
}) => showDialog<void>(
  context: context,
  builder: (context) => AlertDialog(
    title: Text(title),
    scrollable: true,
    content: SizedBox(width: 420, child: PublicKeyBox(publicKey: publicKey)),
    actions: [
      TextButton(
        onPressed: () => Navigator.of(context).pop(),
        child: Text(AppLocalizations.of(context).done),
      ),
    ],
  ),
);
