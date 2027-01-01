import 'package:bitsky/l10n/app_localizations.dart';
import 'package:bitsky/ui/core/app_shell.dart';
import 'package:bitsky/ui/session/terminal_pane.dart';
import 'package:material_ui/material_ui.dart';

/// Tasten, die der Bildschirmtastatur fehlen.
class KeyBar extends StatelessWidget {
  const new({required this.emulator, required this.onCommands, super.key});

  final TerminalEmulator emulator;
  final VoidCallback onCommands;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 6, 8, 6),
      child: Row(
        spacing: 5,
        children: [
          _Key(label: 'Esc', onTap: () => emulator.press(SpecialKey.escape)),
          _Key(label: 'Tab', onTap: () => emulator.press(SpecialKey.tab)),
          ValueListenableBuilder(
            valueListenable: emulator.ctrlArmed,
            builder: (context, armed, _) => _Key(
              label: 'Ctrl',
              active: armed,
              onTap: () => emulator.ctrlArmed.value = !armed,
            ),
          ),
          for (final (icon, name, key) in [
            (Icons.keyboard_arrow_left, l10n.keyLeft, SpecialKey.left),
            (Icons.keyboard_arrow_down, l10n.keyDown, SpecialKey.down),
            (Icons.keyboard_arrow_up, l10n.keyUp, SpecialKey.up),
            (Icons.keyboard_arrow_right, l10n.keyRight, SpecialKey.right),
          ])
            _Key(label: name, icon: icon, onTap: () => emulator.press(key)),
          _Key(
            label: l10n.navCommands,
            icon: Icons.bolt_outlined,
            onTap: onCommands,
          ),
          // Die Leiste unten ist verdeckt, solange die Tastatur offen ist.
          if (KeyboardVisibility.of(context))
            _Key(
              label: l10n.hideKeyboard,
              icon: Icons.keyboard_hide_outlined,
              onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
            ),
        ],
      ),
    );
  }
}

class _Key extends StatelessWidget {
  const new({
    required this.label,
    required this.onTap,
    this.icon,
    this.active = false,
  });

  final String label;
  final IconData? icon;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final foreground = active ? colors.onPrimary : colors.onSurface;
    return Expanded(
      child: Semantics(
        button: true,
        toggled: active ? true : null,
        label: label,
        excludeSemantics: true,
        child: Material(
          color: active ? colors.primary : colors.surfaceContainer,
          borderRadius: BorderRadius.circular(8),
          child: InkWell(
            borderRadius: BorderRadius.circular(8),
            // Der Fokus bleibt im Terminal, sonst klappt die Tastatur zu.
            canRequestFocus: false,
            onTap: onTap,
            child: SizedBox(
              height: 40,
              child: Center(
                child: icon == null
                    ? Text(
                        label,
                        maxLines: 1,
                        style: TextStyle(fontSize: 13, color: foreground),
                      )
                    : Icon(icon, size: 20, color: foreground),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
