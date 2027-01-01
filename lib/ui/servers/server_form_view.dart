import 'package:bitsky/domain/models/server.dart';
import 'package:bitsky/domain/models/server_login.dart';
import 'package:bitsky/domain/models/ssh_key.dart';
import 'package:bitsky/domain/new_id.dart';
import 'package:bitsky/l10n/app_localizations.dart';
import 'package:bitsky/routing/router.dart';
import 'package:bitsky/ui/core/confirm_dialog.dart';
import 'package:bitsky/ui/core/page_body.dart';
import 'package:bitsky/ui/core/secret_field.dart';
import 'package:bitsky/ui/keys/add_key_dialog.dart';
import 'package:bitsky/ui/keys/create_key_dialog.dart';
import 'package:bitsky/ui/servers/server_card.dart';
import 'package:bitsky/ui/servers/server_form_view_model.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Server anlegen oder bearbeiten, alle Felder auf einer Seite.
class ServerFormView extends ConsumerWidget {
  const new({this.serverId, this.fromSession = false, super.key});

  final String? serverId;

  /// Danach zurück zur Verbindung statt zur Serverliste.
  final bool fromSession;

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      switch (ref.watch(serverFormViewModelProvider(serverId))) {
        AsyncValue(value: final data?) => _Form(
          serverId: serverId,
          data: data,
          fromSession: fromSession,
        ),
        _ => const Scaffold(),
      };
}

class _Form extends ConsumerStatefulWidget {
  const new({
    required this.serverId,
    required this.data,
    required this.fromSession,
  });

  final String? serverId;
  final ServerFormData data;
  final bool fromSession;

  @override
  ConsumerState<_Form> createState() => _FormState();
}

class _FormState extends ConsumerState<_Form> {
  final _form = GlobalKey<FormState>();
  late final Server? _old = widget.data.server;
  late final _name = TextEditingController(text: _old?.name);
  late final _group = TextEditingController(text: _old?.group);
  late final _host = TextEditingController(text: _old?.host);
  late final _port = TextEditingController(text: '${_old?.port ?? 22}');
  late final _user = TextEditingController(text: _old?.user);
  final _password = TextEditingController();
  final _groupFocus = FocusNode();
  late ServerIcon _icon = _old?.icon ?? ServerIcon.server;
  late bool _tmux = _old?.tmux ?? false;
  late String? _jumpId =
      widget.data.jumpServers.any((s) => s.id == _old?.jumpId)
      ? _old?.jumpId
      : null;
  late bool _useKey = widget.data.login is KeyLogin;
  late String? _keyId = switch (widget.data.login) {
    KeyLogin(:final keyId) => keyId,
    _ => null,
  };

  ServerFormViewModel get _viewModel =>
      ref.read(serverFormViewModelProvider(widget.serverId).notifier);

  @override
  void dispose() {
    for (final controller in [_name, _group, _host, _port, _user, _password]) {
      controller.dispose();
    }
    _groupFocus.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    final host = _host.text.trim();
    final name = _name.text.trim();
    await _viewModel.save(
      Server(
        id: _old?.id ?? newId(),
        name: name.isEmpty ? host : name,
        host: host,
        port: int.parse(_port.text),
        user: _user.text.trim(),
        group: _group.text.trim(),
        icon: _icon,
        tmux: _tmux,
        jumpId: _jumpId,
        ports: _old?.ports ?? const [],
      ),
      password: _useKey || _password.text.isEmpty ? null : _password.text,
      keyId: _useKey ? _keyId : null,
    );
    if (mounted) _leave();
  }

  void _leave() => widget.fromSession
      ? const SessionRoute().go(context)
      : const ServersRoute().go(context);

  Future<void> _delete() async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await confirmDialog(
      context,
      title: l10n.deleteServerTitle(_old!.name),
      body: [
        l10n.deleteServerBody,
        if (widget.data.reachedThrough > 0)
          l10n.deleteServerJump(widget.data.reachedThrough),
      ].join('\n\n'),
      action: l10n.delete,
    );
    if (!confirmed || !mounted) return;
    // Erst weg von der Seite, danach gibt es den Server nicht mehr.
    final viewModel = _viewModel;
    const ServersRoute().go(context);
    await viewModel.delete();
  }

  Future<void> _forgetHostKey() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final confirmed = await confirmDialog(
      context,
      title: l10n.forgetHostKey,
      body: l10n.forgetHostKeyBody,
      action: l10n.forget,
    );
    if (!confirmed) return;
    await _viewModel.forgetHostKey();
    messenger.showSnackBar(SnackBar(content: Text(l10n.forgotHostKey)));
  }

  Future<void> _addKey(Future<SshKey?> Function(BuildContext) dialog) async {
    final key = await dialog(context);
    if (key != null && mounted) setState(() => _keyId = key.id);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final data = widget.data;
    const gap = SizedBox(height: 12);
    String? required(String? value) =>
        value == null || value.trim().isEmpty ? l10n.fieldRequired : null;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leadingWidth: 110,
        leading: TextButton(onPressed: _leave, child: Text(l10n.cancel)),
        centerTitle: true,
        title: Text(_old == null ? l10n.newServer : l10n.editServer),
        actions: [
          TextButton(onPressed: _save, child: Text(l10n.save)),
          const SizedBox(width: 8),
        ],
      ),
      body: Form(
        key: _form,
        child: PageBody(
          children: [
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              children: [
                for (final icon in ServerIcon.values)
                  IconButton(
                    tooltip: '${l10n.fieldIcon}: ${icon.name}',
                    isSelected: icon == _icon,
                    style: IconButton.styleFrom(
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      backgroundColor: icon == _icon
                          ? colors.primaryContainer
                          : null,
                      foregroundColor: icon == _icon
                          ? colors.onPrimaryContainer
                          : colors.onSurfaceVariant,
                    ),
                    icon: Icon(icon.data),
                    onPressed: () => setState(() => _icon = icon),
                  ),
              ],
            ),
            gap,
            TextFormField(
              controller: _name,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                labelText: l10n.fieldName,
                hintText: l10n.fieldNameHint,
              ),
            ),
            gap,
            RawAutocomplete<String>(
              textEditingController: _group,
              focusNode: _groupFocus,
              optionsBuilder: (value) => data.groups.where(
                (g) =>
                    g != value.text &&
                    g.toLowerCase().contains(value.text.toLowerCase()),
              ),
              fieldViewBuilder: (context, controller, focus, _) =>
                  TextFormField(
                    controller: controller,
                    focusNode: focus,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(labelText: l10n.fieldGroup),
                  ),
              optionsViewBuilder: (context, onSelected, options) => Align(
                alignment: Alignment.topLeft,
                child: Material(
                  elevation: 4,
                  borderRadius: BorderRadius.circular(12),
                  clipBehavior: Clip.antiAlias,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 280,
                      maxHeight: 200,
                    ),
                    child: ListView(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      children: [
                        for (final option in options)
                          ListTile(
                            title: Text(option),
                            onTap: () => onSelected(option),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            gap,
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12,
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _host,
                    autocorrect: false,
                    enableSuggestions: false,
                    keyboardType: TextInputType.url,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(labelText: l10n.fieldHost),
                    validator: (value) =>
                        required(value) ??
                        (value!.trim().contains(RegExp(r'[\s/@]'))
                            ? l10n.fieldHostInvalid
                            : null),
                  ),
                ),
                SizedBox(
                  width: 96,
                  child: TextFormField(
                    controller: _port,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: l10n.fieldPort,
                      errorMaxLines: 2,
                    ),
                    validator: (value) {
                      final port = int.tryParse(value ?? '') ?? 0;
                      return port < 1 || port > 65535
                          ? l10n.fieldPortInvalid
                          : null;
                    },
                  ),
                ),
              ],
            ),
            gap,
            TextFormField(
              controller: _user,
              autocorrect: false,
              enableSuggestions: false,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(labelText: l10n.fieldUser),
              validator: required,
            ),
            const SizedBox(height: 20),
            SegmentedButton<bool>(
              segments: [
                ButtonSegment(value: false, label: Text(l10n.loginPassword)),
                ButtonSegment(value: true, label: Text(l10n.loginKey)),
              ],
              selected: {_useKey},
              showSelectedIcon: false,
              onSelectionChanged: (value) =>
                  setState(() => _useKey = value.single),
            ),
            gap,
            if (_useKey) ...[
              if (data.keys.isNotEmpty) ...[
                DropdownButtonFormField<String>(
                  // Neu aufbauen, wenn ein Schlüssel dazugekommen ist.
                  key: ValueKey((_keyId, data.keys.length)),
                  initialValue: data.keys.any((k) => k.id == _keyId)
                      ? _keyId
                      : null,
                  isExpanded: true,
                  decoration: InputDecoration(labelText: l10n.keyChoose),
                  items: [
                    for (final key in data.keys)
                      DropdownMenuItem(value: key.id, child: Text(key.name)),
                  ],
                  validator: (value) =>
                      value == null ? l10n.fieldRequired : null,
                  onChanged: (value) => setState(() => _keyId = value),
                ),
                gap,
              ] else
                // Ohne Auswahl darf nicht gespeichert werden.
                FormField<String>(
                  validator: (_) => l10n.fieldRequired,
                  builder: (field) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(
                      l10n.keyNone,
                      style: TextStyle(
                        color: field.hasError
                            ? colors.error
                            : colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
              Align(
                alignment: Alignment.centerLeft,
                child: Wrap(
                  spacing: 8,
                  children: [
                    TextButton.icon(
                      icon: const Icon(Icons.add),
                      label: Text(l10n.keyAdd),
                      onPressed: () => _addKey(showAddKeyDialog),
                    ),
                    TextButton.icon(
                      icon: const Icon(Icons.auto_awesome_outlined),
                      label: Text(l10n.keyCreate),
                      onPressed: () => _addKey(showCreateKeyDialog),
                    ),
                  ],
                ),
              ),
            ] else
              SecretField(
                controller: _password,
                label: l10n.password,
                hint: data.login is PasswordLogin
                    ? l10n.passwordKept
                    : l10n.passwordOptional,
              ),
            if (data.jumpServers.isNotEmpty) ...[
              gap,
              DropdownButtonFormField<String?>(
                initialValue: _jumpId,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: l10n.fieldJump,
                  helperText: _jumpId == null ? null : l10n.fieldJumpHint,
                  helperMaxLines: 3,
                ),
                items: [
                  DropdownMenuItem(child: Text(l10n.jumpDirect)),
                  for (final server in data.jumpServers)
                    DropdownMenuItem(
                      value: server.id,
                      child: Text(server.name),
                    ),
                ],
                onChanged: (value) => setState(() => _jumpId = value),
              ),
            ],
            gap,
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.tmuxTitle),
              subtitle: Text(l10n.tmuxHint),
              value: _tmux,
              onChanged: (value) => setState(() => _tmux = value),
            ),
            if (_old != null) ...[
              const SizedBox(height: 12),
              const Divider(),
              if (data.hasHostKey)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.fingerprint),
                  title: Text(l10n.forgetHostKey),
                  onTap: _forgetHostKey,
                ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                iconColor: colors.error,
                textColor: colors.error,
                leading: const Icon(Icons.delete_outline),
                title: Text(l10n.delete),
                onTap: _delete,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
