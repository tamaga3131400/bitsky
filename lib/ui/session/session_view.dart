import 'dart:async';

import 'package:bitsky/data/services/ssh_service.dart';
import 'package:bitsky/domain/models/server.dart';
import 'package:bitsky/l10n/app_localizations.dart';
import 'package:bitsky/routing/router.dart';
import 'package:bitsky/ui/commands/command_form.dart';
import 'package:bitsky/ui/commands/command_panel.dart';
import 'package:bitsky/ui/commands/commands_view_model.dart';
import 'package:bitsky/ui/core/empty_hint.dart';
import 'package:bitsky/ui/core/split_view.dart';
import 'package:bitsky/ui/files/files_pane.dart';
import 'package:bitsky/ui/ports/ports_pane.dart';
import 'package:bitsky/ui/session/connection_overview.dart';
import 'package:bitsky/ui/session/key_bar.dart';
import 'package:bitsky/ui/session/secret_prompt.dart';
import 'package:bitsky/ui/session/session_status.dart';
import 'package:bitsky/ui/session/sessions_view_model.dart';
import 'package:bitsky/ui/session/terminal_pane.dart';
import 'package:bitsky/ui/settings/settings_view_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Offene Verbindungen: Tabs oben, darunter das Terminal.
class SessionView extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(sessionsViewModelProvider);
    final active = state.active;
    if (active == null) {
      return Scaffold(
        body: EmptyHint(
          icon: Icons.terminal,
          title: l10n.noSessions,
          body: l10n.noSessionsHint,
        ),
      );
    }
    final alwaysDark = ref.watch(
      settingsViewModelProvider.select((s) => s.terminalAlwaysDark),
    );
    final brightness = alwaysDark
        ? Brightness.dark
        : Theme.of(context).brightness;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _TabStrip(state: state),
            const Divider(),
            Expanded(
              child: ColoredBox(
                // Nur hinter dem Terminal, das immer dunkel sein kann.
                color: switch (active.status) {
                  TabConnected() ||
                  TabClosed() ||
                  TabReconnecting() => TerminalPane.backgroundFor(brightness),
                  _ => Theme.of(context).colorScheme.surface,
                },
                child: _TabBody(
                  key: ValueKey(active.id),
                  tab: active,
                  brightness: brightness,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TabStrip extends ConsumerWidget {
  const new({required this.state});

  final SessionsState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final viewModel = ref.read(sessionsViewModelProvider.notifier);
    final colors = Theme.of(context).colorScheme;
    return SizedBox(
      height: 48,
      child: Row(
        children: [
          Expanded(
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              children: [
                for (final tab in state.tabs)
                  Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: InputChip(
                      label: Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 8,
                        children: [
                          if (tab.activity case final activity?)
                            StatusDot(activity),
                          Text(tab.server.name),
                        ],
                      ),
                      tooltip: describeStatus(context, tab),
                      selected: tab.id == state.activeId,
                      showCheckmark: false,
                      side: BorderSide.none,
                      backgroundColor: colors.surface,
                      selectedColor: colors.secondaryContainer,
                      onPressed: () => viewModel.select(tab.id),
                      onDeleted: () => viewModel.close(tab.id),
                      deleteButtonTooltipMessage: l10n.closeTab,
                      deleteIcon: const Icon(Icons.close, size: 16),
                    ),
                  ),
              ],
            ),
          ),
          IconButton(
            tooltip: l10n.newTab,
            icon: const Icon(Icons.add),
            // Ohne stehende Verbindung zuerst die Übersicht.
            onPressed: () => viewModel.openNew(
              state.active!.server,
              connect: state.active!.status is TabConnected,
            ),
          ),
        ],
      ),
    );
  }
}

class _TabBody extends ConsumerWidget {
  const new({required this.tab, required this.brightness, super.key});

  final SessionTab tab;
  final Brightness brightness;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final viewModel = ref.read(sessionsViewModelProvider.notifier);
    final reconnect = FilledButton(
      onPressed: () => viewModel.reconnect(tab.id),
      child: Text(l10n.reconnect),
    );
    void editServer(Server server) =>
        EditSessionServerRoute(id: server.id).go(context);
    Widget editButton(Server server) => TextButton(
      onPressed: () => editServer(server),
      child: Text(l10n.editServer),
    );
    void answer(String secret, {required bool remember}) =>
        viewModel.answerSecret(tab.id, secret, remember: remember);

    return switch (tab.status) {
      TabConnected() || TabClosed() || TabReconnecting() => _Session(
        tab: tab,
        emulator: viewModel.emulatorOf(tab.id),
        brightness: brightness,
        onShow: (pane) => viewModel.show(tab.id, pane),
        banner: switch (tab.status) {
          TabClosed() => _Banner(
            text: l10n.disconnected,
            action: Wrap(
              spacing: 8,
              children: [
                TextButton(
                  onPressed: () => editServer(tab.server),
                  child: Text(l10n.edit),
                ),
                reconnect,
              ],
            ),
          ),
          TabReconnecting() => _Banner(
            text: l10n.reconnecting,
            action: TextButton(
              onPressed: () => viewModel.stopReconnecting(tab.id),
              child: Text(l10n.cancel),
            ),
          ),
          _ => null,
        },
      ),
      TabAskPassword(:final server, :final retry) => SecretPrompt(
        key: ValueKey(tab.status),
        title: l10n.passwordFor(server.name),
        label: l10n.password,
        hint: l10n.passwordPromptHint,
        error: retry ? l10n.passwordRejected : null,
        onSubmit: answer,
        onEdit: () => editServer(server),
      ),
      TabAskPassphrase(:final server, :final keyName, :final retry) =>
        SecretPrompt(
          key: ValueKey(tab.status),
          title: l10n.passphraseFor(keyName),
          label: l10n.passphrase,
          hint: l10n.passphrasePromptHint,
          error: retry ? l10n.wrongPassphrase : null,
          onSubmit: answer,
          onEdit: () => editServer(server),
        ),
      TabReady() => ConnectionOverview(
        server: tab.server,
        actions: [
          editButton(tab.server),
          FilledButton(
            // So genügt am Mac die Eingabetaste.
            autofocus: true,
            onPressed: () => viewModel.reconnect(tab.id),
            child: Text(l10n.connect),
          ),
        ],
      ),
      TabConnecting() => ConnectionOverview(
        server: tab.server,
        title: l10n.connecting(tab.server.name),
        busy: true,
        actions: [
          OutlinedButton(
            onPressed: () => viewModel.cancelConnecting(tab.id),
            child: Text(l10n.cancel),
          ),
        ],
      ),
      TabAskHostKey(:final key) => EmptyHint(
        icon: Icons.verified_user_outlined,
        title: l10n.hostKeyUnknownTitle,
        body:
            '${l10n.hostKeyUnknownBody(key.host)}\n\n'
            '${key.type}\n${key.fingerprint}',
        action: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 8,
          children: [
            TextButton(
              onPressed: () => viewModel.answerHostKey(tab.id, trust: false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () => viewModel.answerHostKey(tab.id, trust: true),
              child: Text(l10n.trust),
            ),
          ],
        ),
      ),
      TabHostKeyChanged(:final key) => EmptyHint(
        icon: Icons.gpp_bad_outlined,
        title: l10n.hostKeyChangedTitle,
        body:
            '${l10n.hostKeyChangedBody(key.host)}\n\n'
            '${key.type}\n${key.fingerprint}',
        action: editButton(tab.server),
      ),
      TabFailed(failure: final reason, :final server, :final detail) =>
        ConnectionOverview(
          server: tab.server,
          failed: true,
          title: switch (reason) {
            SshFailure.unreachable => l10n.failureUnreachable,
            SshFailure.interrupted => l10n.failureInterrupted,
            SshFailure.forwardingDenied => l10n.failureForwarding,
            SshFailure.authFailed => l10n.failureAuth,
            SshFailure.badKey => l10n.failureBadKey,
            SshFailure.hostKeyRejected ||
            SshFailure.passphraseNeeded ||
            SshFailure.wrongPassphrase ||
            SshFailure.other => l10n.failureOther,
          },
          message: switch (reason) {
            SshFailure.authFailed => l10n.failureAuthHint(server.user),
            SshFailure.forwardingDenied => l10n.failureForwardingHint(
              server.name,
            ),
            // Wo die Überschrift nicht reicht, hilft die technische Meldung.
            SshFailure.other when detail.isNotEmpty => detail,
            SshFailure.interrupted => l10n.failureInterruptedHint,
            _ when server.id != tab.server.id => l10n.failureAtJump(
              server.name,
            ),
            _ => null,
          },
          actions: [editButton(server), reconnect],
        ),
    };
  }
}

/// Ein verbundener Tab: Terminal, Dateien oder Ports.
class _Session extends ConsumerStatefulWidget {
  const new({
    required this.tab,
    required this.emulator,
    required this.brightness,
    required this.onShow,
    this.banner,
  });

  final SessionTab tab;
  final TerminalEmulator emulator;
  final Brightness brightness;
  final ValueChanged<SessionPane> onShow;
  final Widget? banner;

  @override
  ConsumerState<_Session> createState() => _SessionState();
}

class _SessionState extends ConsumerState<_Session> {
  final _terminalFocus = FocusNode();
  final _searchFocus = FocusNode();

  @override
  void dispose() {
    _terminalFocus.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  /// `null`, solange der Tab nicht verbunden ist.
  CommandTarget? _target({VoidCallback? onSent}) =>
      widget.tab.status is TabConnected
      ? (
          serverName: widget.tab.server.name,
          send: (command, {required run}) {
            widget.emulator.send(command, run: run);
            onSent?.call();
            _terminalFocus.requestFocus();
          },
        )
      : null;

  void _setColumn({required bool open}) {
    ref.read(commandColumnProvider.notifier).show(open: open);
    if (!open) return _terminalFocus.requestFocus();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _searchFocus.requestFocus();
    });
  }

  Future<void> _showSheet() => showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (context) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.75,
        child: CommandPanel(
          target: _target(onSent: () => Navigator.of(context).pop()),
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final _Session(:tab, :emulator, :brightness, :onShow, :banner) = widget;
    final touch =
        defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.android;
    final showsTerminal = tab.pane == SessionPane.terminal;
    final surface = Theme.of(context).colorScheme.surface;
    return LayoutBuilder(
      builder: (context, constraints) {
        // Ab hier passen die Befehle neben das Terminal.
        final wide = constraints.maxWidth >= PaneSplit.commands.minWidth;
        final column =
            wide && showsTerminal && ref.watch(commandColumnProvider);
        void toggleCommands() =>
            wide ? _setColumn(open: !column) : unawaited(_showSheet());
        void findCommand() {
          onShow(SessionPane.terminal);
          wide ? _setColumn(open: true) : unawaited(_showSheet());
        }

        final session = Column(
          children: [
            _PaneSwitch(
              pane: tab.pane,
              onShow: onShow,
              commandsOpen: column,
              // Am Handy steht der Knopf in der Tastenleiste.
              onCommands: touch || !showsTerminal ? null : toggleCommands,
            ),
            Expanded(
              child: showsTerminal
                  ? TerminalPane(
                      emulator: emulator,
                      brightness: brightness,
                      focusNode: _terminalFocus,
                    )
                  : Material(
                      color: surface,
                      child: tab.pane == SessionPane.files
                          ? FilesPane(
                              tabId: tab.id,
                              serverName: tab.server.name,
                            )
                          : PortsPane(
                              serverId: tab.server.id,
                              connected: tab.status is TabConnected,
                            ),
                    ),
            ),
            ?banner,
            if (touch && showsTerminal)
              ColoredBox(
                color: surface,
                child: KeyBar(emulator: emulator, onCommands: toggleCommands),
              ),
          ],
        );
        return CallbackShortcuts(
          bindings: {
            const SingleActivator(LogicalKeyboardKey.keyK, meta: true):
                findCommand,
          },
          child: SplitView(
            split: PaneSplit.commands,
            first: session,
            second: column
                ? ColoredBox(
                    color: Theme.of(context).colorScheme.surfaceContainerLow,
                    child: CommandPanel(
                      target: _target(),
                      searchFocus: _searchFocus,
                      onClose: () => _setColumn(open: false),
                    ),
                  )
                : null,
          ),
        );
      },
    );
  }
}

class _PaneSwitch extends StatelessWidget {
  const new({
    required this.pane,
    required this.onShow,
    required this.commandsOpen,
    required this.onCommands,
  });

  final SessionPane pane;
  final ValueChanged<SessionPane> onShow;
  final bool commandsOpen;
  final VoidCallback? onCommands;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: colors.surface,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          children: [
            Expanded(
              // Auf schmalen Handys wird es mit großer Schrift sonst zu breit.
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  spacing: 4,
                  children: [
                    for (final (value, icon, label) in [
                      (SessionPane.terminal, Icons.terminal, l10n.navTerminal),
                      (
                        SessionPane.files,
                        Icons.folder_outlined,
                        l10n.paneFiles,
                      ),
                      (SessionPane.ports, Icons.swap_horiz, l10n.panePorts),
                    ])
                      TextButton.icon(
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          foregroundColor: value == pane
                              ? colors.onSecondaryContainer
                              : colors.onSurface,
                          backgroundColor: value == pane
                              ? colors.secondaryContainer
                              : null,
                        ),
                        onPressed: () => onShow(value),
                        icon: Icon(icon, size: 18),
                        label: Semantics(
                          selected: value == pane,
                          child: Text(label),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            if (onCommands case final onCommands?)
              TextButton.icon(
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  foregroundColor: commandsOpen
                      ? colors.onSecondaryContainer
                      : colors.onSurface,
                  backgroundColor: commandsOpen
                      ? colors.secondaryContainer
                      : null,
                ),
                onPressed: onCommands,
                icon: const Icon(Icons.bolt_outlined, size: 18),
                label: Text(l10n.navCommands),
              ),
          ],
        ),
      ),
    );
  }
}

class _Banner extends StatelessWidget {
  const new({required this.text, required this.action});

  final String text;
  final Widget action;

  @override
  Widget build(BuildContext context) => Material(
    color: Theme.of(context).colorScheme.surfaceContainer,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: SizedBox(
        width: double.infinity,
        // Bei großer Schrift rücken die Knöpfe unter den Text.
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          children: [Text(text), action],
        ),
      ),
    ),
  );
}
