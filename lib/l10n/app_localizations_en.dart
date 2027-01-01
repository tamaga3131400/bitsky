// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get navServers => 'Servers';

  @override
  String get navTerminal => 'Terminal';

  @override
  String get navCommands => 'Commands';

  @override
  String get navSettings => 'Settings';

  @override
  String get search => 'Search';

  @override
  String get addServer => 'Add server';

  @override
  String get noServers => 'No servers yet';

  @override
  String get noMatches => 'No matches';

  @override
  String openTabs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tabs',
      one: '1 tab',
    );
    return '$_temp0';
  }

  @override
  String get noSessions => 'No open connection';

  @override
  String get noSessionsHint => 'Choose a server to connect.';

  @override
  String connecting(String name) {
    return 'Connecting to $name …';
  }

  @override
  String get disconnected => 'Connection closed';

  @override
  String get reconnect => 'Reconnect';

  @override
  String get newTab => 'New tab';

  @override
  String get closeTab => 'Close tab';

  @override
  String get commandSearch => 'Search commands';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get allCommands => 'All';

  @override
  String get ownCommands => 'My commands';

  @override
  String get commandAdd => 'New command';

  @override
  String get commandEdit => 'Edit command';

  @override
  String get commandText => 'Command';

  @override
  String commandTextHint(String example) {
    return 'With $example the app asks for a value before inserting. Join several commands with &&.';
  }

  @override
  String get commandHint => 'Description (optional)';

  @override
  String get commandAsk => 'Ask before running';

  @override
  String get commandAskHint => 'For commands that change or delete something';

  @override
  String get commandChanges => 'Changes something, the app asks first';

  @override
  String get commandForMac =>
      'This command belongs in your Mac’s terminal, not on the server.';

  @override
  String get commandNotConnected =>
      'No server is connected right now. You can copy the command.';

  @override
  String get commandInsert => 'Insert';

  @override
  String get commandRun => 'Run';

  @override
  String commandConfirm(String server) {
    return 'Run on “$server”?';
  }

  @override
  String commandTarget(String server) {
    return 'Goes to: $server';
  }

  @override
  String get commandNoMatches =>
      'Nothing found. Turn on more commands under “Packs”.';

  @override
  String get packs => 'Packs';

  @override
  String get packAlwaysOn => 'Always on';

  @override
  String packCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commands',
      one: '1 command',
    );
    return '$_temp0';
  }

  @override
  String get copy => 'Copy';

  @override
  String get copied => 'Copied';

  @override
  String get appearance => 'Appearance';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get terminalAlwaysDark => 'Terminal always dark';

  @override
  String get openSection => 'Open';

  @override
  String get trust => 'Trust';

  @override
  String get cancel => 'Cancel';

  @override
  String get hostKeyUnknownTitle => 'Trust this server?';

  @override
  String hostKeyUnknownBody(String host) {
    return 'You are connecting to $host for the first time. Compare the fingerprint if you know it.';
  }

  @override
  String get hostKeyChangedTitle => 'Warning: key changed';

  @override
  String hostKeyChangedBody(String host) {
    return '$host identifies itself with a different key than before. This happens after a reinstall, but it can also be an attack. The connection was stopped.\n\nDid you reinstall the server yourself? Then you can forget the old fingerprint under “Edit” for this server.';
  }

  @override
  String get failureUnreachable => 'Server unreachable';

  @override
  String get failureAuth => 'Sign-in rejected';

  @override
  String get failureOther => 'Connection failed';

  @override
  String get keyLeft => 'Arrow left';

  @override
  String get keyDown => 'Arrow down';

  @override
  String get keyUp => 'Arrow up';

  @override
  String get keyRight => 'Arrow right';

  @override
  String get hideKeyboard => 'Hide keyboard';

  @override
  String get reconnecting => 'Connection interrupted. Reconnecting …';

  @override
  String get failureInterrupted => 'The server closed the connection';

  @override
  String get failureBadKey => 'The key is damaged or in an unknown format';

  @override
  String passwordFor(String name) {
    return 'Password for $name';
  }

  @override
  String passphraseFor(String name) {
    return 'Passphrase for $name';
  }

  @override
  String get password => 'Password';

  @override
  String get passphrase => 'Passphrase';

  @override
  String get wrongPassword => 'Wrong password';

  @override
  String get wrongPassphrase => 'Wrong passphrase';

  @override
  String get passwordRejected => 'The server rejected the password';

  @override
  String get paneFiles => 'Files (SFTP)';

  @override
  String get fieldLogin => 'Sign-in';

  @override
  String get loginPasswordSaved => 'Password saved';

  @override
  String loginKeyNamed(String name) {
    return 'Key “$name”';
  }

  @override
  String get loginAsked => 'Asks for a password';

  @override
  String get statusReady => 'Not connected yet';

  @override
  String statusConnected(String time) {
    return 'Connected since $time';
  }

  @override
  String statusClosed(String time) {
    return 'Disconnected since $time';
  }

  @override
  String get statusFailed => 'Not connected';

  @override
  String get statusConnecting => 'Connecting …';

  @override
  String get statusReconnecting => 'Reconnecting …';

  @override
  String get statusWaiting => 'Waiting for you';

  @override
  String get thisMac => 'This Mac';

  @override
  String get refresh => 'Refresh';

  @override
  String get homeFolder => 'Home folder';

  @override
  String get newFolder => 'New folder';

  @override
  String get upload => 'Upload';

  @override
  String get download => 'Download';

  @override
  String uploadFile(String name) {
    return 'Upload $name';
  }

  @override
  String downloadFile(String name) {
    return 'Download $name';
  }

  @override
  String moreFor(String name) {
    return 'More for $name';
  }

  @override
  String get rename => 'Rename';

  @override
  String get editText => 'Edit';

  @override
  String get emptyFolder => 'This folder is empty';

  @override
  String get tryAgain => 'Try again';

  @override
  String get close => 'Close';

  @override
  String get dismiss => 'Dismiss';

  @override
  String today(String time) {
    return 'Today, $time';
  }

  @override
  String get localFolderFailed => 'The app may not read this folder';

  @override
  String get nameInvalid => 'The name must not contain a slash';

  @override
  String get replace => 'Replace';

  @override
  String replaceTitle(String name) {
    return '“$name” already exists there';
  }

  @override
  String get replaceFileBody => 'The existing file will be overwritten.';

  @override
  String get replaceFolderBody =>
      'The folders will be merged. Files with the same name are overwritten, all others stay.';

  @override
  String deleteFileTitle(String name) {
    return 'Delete “$name”?';
  }

  @override
  String get deleteFileBody => 'This cannot be undone on the server.';

  @override
  String get deleteFolderBody =>
      'The folder is deleted with everything in it. This cannot be undone on the server.';

  @override
  String transfersWaiting(int count) {
    return '$count more';
  }

  @override
  String get fileNotFound => 'This no longer exists on the server';

  @override
  String get fileDenied => 'You do not have permission for this on the server';

  @override
  String get fileExists => 'Something with this name already exists';

  @override
  String get fileChanged => 'The file has been changed in the meantime';

  @override
  String get fileChangedBody =>
      'Someone or a program on the server changed it after you opened it. Overwriting discards that change.';

  @override
  String get overwrite => 'Overwrite';

  @override
  String get fileNotText =>
      'This is not a text file, or it is too large to edit';

  @override
  String get fileUnsupported => 'This server does not offer file access (SFTP)';

  @override
  String get fileLost => 'No connection to the server';

  @override
  String get fileOther => 'That did not work';

  @override
  String get saved => 'Saved';

  @override
  String get discard => 'Discard';

  @override
  String get discardTitle => 'Discard changes?';

  @override
  String get discardBody => 'You have not saved yet.';

  @override
  String get mixedLineBreaks =>
      'This file has mixed line endings. Saving makes them uniform.';

  @override
  String get failureInterruptedHint =>
      'After failed sign-ins many servers block you for a short time. Wait a moment and try again.';

  @override
  String importWithJump(String name) {
    return 'through $name';
  }

  @override
  String importWithPorts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ports',
      one: '1 port',
    );
    return '$_temp0';
  }

  @override
  String get panePorts => 'Ports';

  @override
  String get portAdd => 'Forward a port';

  @override
  String get portEdit => 'Edit forwarding';

  @override
  String get portsEmpty => 'No forwarding yet';

  @override
  String get portsEmptyHint =>
      'Open a website or database of the server on this device as if it were running here.';

  @override
  String get portsBackgroundHint =>
      'Forwarding only runs while the app is open.';

  @override
  String get portDialogHint =>
      'The server’s service is then available on this device at 127.0.0.1, and only here.';

  @override
  String get portRemote => 'Port on the server';

  @override
  String get portLocal => 'Port on this device';

  @override
  String get portHost => 'Address as seen from the server';

  @override
  String get portHostHint => '“localhost” is the server itself.';

  @override
  String get portName => 'Name (optional)';

  @override
  String portOpen(String address) {
    return 'Open at $address';
  }

  @override
  String get portOff => 'Off';

  @override
  String get portWaiting => 'Starts once the server is connected';

  @override
  String get portCopy => 'Copy address';

  @override
  String portCopied(String address) {
    return '$address copied';
  }

  @override
  String portInUse(int port) {
    return 'Port $port is already in use on this device. Choose another one.';
  }

  @override
  String portNotAllowed(int port) {
    return 'Port $port is blocked on this device. Use one from 1024 up.';
  }

  @override
  String get portDenied =>
      'The server does not allow forwarding (AllowTcpForwarding).';

  @override
  String portNoAnswer(String target) {
    return 'Nothing answered at $target. Is the service running?';
  }

  @override
  String get portOther => 'Forwarding failed';

  @override
  String get fieldJump => 'Connect through';

  @override
  String get jumpDirect => 'Directly';

  @override
  String get fieldJumpHint =>
      'The app first connects to this server and goes on from there.';

  @override
  String deleteServerJump(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count servers are',
      one: 'One server is',
    );
    return '$_temp0 reached through this one and will connect directly afterwards.';
  }

  @override
  String get failureForwarding => 'The jump server does not forward';

  @override
  String failureForwardingHint(String name) {
    return 'On the way to “$name” the jump server refused to forward. It needs “AllowTcpForwarding yes”.';
  }

  @override
  String failureAtJump(String name) {
    return 'This concerns the jump server “$name”.';
  }

  @override
  String get passwordPromptHint =>
      'Do you log in with a key? Then add it under “Edit server”.';

  @override
  String get passphrasePromptHint =>
      'This key is protected by its own passphrase. It is not the server’s password.';

  @override
  String failureAuthHint(String user) {
    return 'The server does not let the user “$user” in with this key. Check whether the user is right and whether it is the right key.';
  }

  @override
  String get rememberSecret => 'Remember';

  @override
  String get connect => 'Connect';

  @override
  String get show => 'Show';

  @override
  String get hide => 'Hide';

  @override
  String get open => 'Open';

  @override
  String get save => 'Save';

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get add => 'Add';

  @override
  String get more => 'More';

  @override
  String get newServer => 'New server';

  @override
  String get editServer => 'Edit server';

  @override
  String get fieldIcon => 'Icon';

  @override
  String get fieldName => 'Name';

  @override
  String get fieldNameHint => 'Leave empty to use the address';

  @override
  String get fieldGroup => 'Group';

  @override
  String get fieldHost => 'Address';

  @override
  String get fieldPort => 'Port';

  @override
  String get fieldUser => 'User';

  @override
  String get fieldRequired => 'Required';

  @override
  String get fieldHostInvalid => 'Only the address, no spaces';

  @override
  String get fieldPortInvalid => '1 to 65535';

  @override
  String get loginPassword => 'Password';

  @override
  String get loginKey => 'Key';

  @override
  String get passwordOptional => 'Leave empty to be asked when connecting';

  @override
  String get passwordKept => 'Saved. Leave empty to keep it';

  @override
  String get keyChoose => 'Choose key';

  @override
  String get keyNone => 'No key saved yet';

  @override
  String get tmuxTitle => 'Keep running with tmux';

  @override
  String get tmuxHint =>
      'If the connection drops, your session keeps running on the server. This needs tmux installed there.';

  @override
  String get forgetHostKey => 'Forget fingerprint';

  @override
  String get forgetHostKeyBody =>
      'The next time you connect, the app shows the new fingerprint and asks you. Only do this if you know why it changed.';

  @override
  String get forget => 'Forget';

  @override
  String get forgotHostKey => 'Fingerprint forgotten';

  @override
  String deleteServerTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get deleteServerBody =>
      'The entry and its sign-in are deleted from the app. Nothing changes on the server itself.';

  @override
  String get keysTitle => 'Keys';

  @override
  String get keysHint => 'Private SSH keys, encrypted on this device';

  @override
  String get keyAdd => 'Add key';

  @override
  String get keyCreate => 'Create new key';

  @override
  String get keyCreatePrivate =>
      'Stays here: encrypted in this app on this device. You never share it.';

  @override
  String get keyCreatePublic =>
      'Goes on the server. It is not secret. You can copy it after creating.';

  @override
  String get keyCreated => 'Key is ready';

  @override
  String get publicKey => 'Public key';

  @override
  String get publicKeyHint =>
      'The server must know this key, otherwise it rejects you. Connect as before, paste the command into the terminal and press Enter. It adds the key to ~/.ssh/authorized_keys.';

  @override
  String get publicKeyCopyCommand => 'Copy command for the server';

  @override
  String get publicKeyCopy => 'Copy only the key';

  @override
  String get create => 'Create';

  @override
  String get done => 'Done';

  @override
  String get keyFromFile => 'Load from file';

  @override
  String get keyPath => 'Or enter a path';

  @override
  String get keyPathNotFound => 'This file does not exist';

  @override
  String get keyPathLoad => 'Load';

  @override
  String get keyPem => 'Private key';

  @override
  String get keyPemHint => 'Starts with -----BEGIN';

  @override
  String get keyInvalid => 'This is not a supported private key';

  @override
  String get keyLocked => 'Protected with a passphrase';

  @override
  String get keyPassphraseHint => 'Leave empty to be asked when connecting';

  @override
  String keyUsedBy(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Used by $count servers',
      one: 'Used by 1 server',
      zero: 'Not used',
    );
    return '$_temp0';
  }

  @override
  String deleteKeyTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String deleteKeyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count servers use this key and will ask for a password.',
      one: '1 server uses this key and will ask for a password.',
      zero: 'No server uses this key.',
    );
    return '$_temp0 This cannot be undone.';
  }

  @override
  String get dataSection => 'Data';

  @override
  String get importTitle => 'Import';

  @override
  String get importHint => 'Bring in servers from other apps';

  @override
  String get importTermiusHint => 'Servers, passwords and keys';

  @override
  String get importTermiusFilesHint =>
      'Select export.json and the keys together';

  @override
  String get importTermiusHelp =>
      'Termius has no export of its own. The free tool termius-export reads your data on this Mac and sends nothing to the internet. You need uv to start it.';

  @override
  String get importTermiusStep1 =>
      'Quit Termius. Copy the command and run it in the terminal.';

  @override
  String get importTermiusStep2 =>
      'Your Mac asks for the keychain. Enter your Mac password and click “Allow”.';

  @override
  String get importTermiusStep3 => 'Select the new folder termius-export here.';

  @override
  String get importTermiusWarning =>
      'The folder contains your passwords and keys in plain text. Delete it right after the import.';

  @override
  String get copyCommand => 'Copy command';

  @override
  String get chooseFolder => 'Choose folder';

  @override
  String get importLoginAdded => 'missing details will be added';

  @override
  String get importLoginReplaced => 'login will be replaced';

  @override
  String importLooseKeys(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more keys',
      one: '1 more key',
    );
    return '$_temp0';
  }

  @override
  String importConfirmKeys(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Import $count keys',
      one: 'Import 1 key',
    );
    return '$_temp0';
  }

  @override
  String importDoneKeys(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keys imported',
      one: '1 key imported',
    );
    return '$_temp0';
  }

  @override
  String get importTabbyHint => 'File config.yaml';

  @override
  String get importSshFolderHint => 'In the folder .ssh, just click “Open”';

  @override
  String get importSshFilesHint =>
      'Select config, keys and known_hosts together';

  @override
  String get importOther => 'Other file';

  @override
  String get importOtherHint => 'Detected automatically';

  @override
  String get importFailed =>
      'No servers were found in it. Check that it is the right file.';

  @override
  String get importOpenVault => 'Open Tabby vault';

  @override
  String get importOpenVaultHint => 'Also imports the passwords';

  @override
  String get importVaultPassword => 'Vault password from Tabby';

  @override
  String get importAllLocked =>
      'This file is fully encrypted. Open the vault first.';

  @override
  String get importNothing => 'No servers found';

  @override
  String get importAddKeys => 'Add key files';

  @override
  String importAddKeysHint(String names) {
    return 'Missing: $names';
  }

  @override
  String importWithKey(String name) {
    return 'key $name';
  }

  @override
  String get importWithPassword => 'with password';

  @override
  String importKeyMissing(String name) {
    return 'key $name missing';
  }

  @override
  String get importExists => 'already there';

  @override
  String importNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notes',
      one: '1 note',
    );
    return '$_temp0';
  }

  @override
  String importConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Import $count servers',
      one: 'Import 1 server',
    );
    return '$_temp0';
  }

  @override
  String importDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count servers imported',
      one: '1 server imported',
    );
    return '$_temp0';
  }

  @override
  String get noteJumpHost => 'Jump host not found, or several in a row';

  @override
  String get notePortForwarding =>
      'Only forwarding from the server to this device is imported';

  @override
  String get noteProxy => 'Proxy is not supported';

  @override
  String get noteNoHost => 'Skipped because the address is missing';

  @override
  String get noteNotSsh => 'Skipped because it is not an SSH connection';

  @override
  String get noteInclude => 'Included file is outside the selection';

  @override
  String get noteMatch => 'Match block is not evaluated';

  @override
  String get noteKeyUnusable => 'Key is in an unknown format';

  @override
  String get importCsv => 'Table (CSV)';

  @override
  String get importCsvHint => 'One row per server, for example from Excel';

  @override
  String get importMore => 'More programs';

  @override
  String get importExperimental => 'experimental';

  @override
  String get importMoreHint =>
      'Tested with recreated samples, not with real files from every program. Please check the preview carefully.';

  @override
  String get importElectermHint => 'Export the bookmarks as .json';

  @override
  String get importFileZillaHint => 'File → Export, SFTP servers only';

  @override
  String get importITermHint => 'Save profiles that start ssh as JSON';

  @override
  String get importMobaHint => 'Export the sessions as .mxtsessions';

  @override
  String get importMRemoteHint => 'File confCons.xml';

  @override
  String get importPuttyHint =>
      'Export HKEY_CURRENT_USER\\Software\\SimonTatham in regedit. Select the keys (.ppk) along with it';

  @override
  String get importRemminaHint => 'Files from ~/.local/share/remmina';

  @override
  String get importCrtHint => 'Tools → Export Settings, as .xml';

  @override
  String get importWindowsTerminalHint =>
      'settings.json with profiles that start ssh';

  @override
  String get importWinScpHint => 'Export the configuration (WinSCP.ini)';

  @override
  String get importXshellHint => 'File → Export (.xts) or single .xsh files';

  @override
  String get notePasswordLocked =>
      'The password is encrypted. The app asks for it on the first connection';

  @override
  String get noteFileEncrypted =>
      'The whole file is encrypted. Save it once without encryption in that program';

  @override
  String get csvColumns => 'Assign columns';

  @override
  String get csvColumnsHint => 'In case something was not recognized correctly';

  @override
  String get csvHostMissing => 'Choose the column that holds the address';

  @override
  String get csvNoColumn => 'Not included';

  @override
  String csvColumn(int number) {
    return 'Column $number';
  }

  @override
  String get csvHost => 'Address';

  @override
  String get csvName => 'Name';

  @override
  String get csvPort => 'Port';

  @override
  String get csvUser => 'User';

  @override
  String get csvPassword => 'Password';

  @override
  String get csvGroup => 'Group';

  @override
  String get syncTitle => 'Sync and backup';

  @override
  String get syncHint => 'The same on all your devices';

  @override
  String get syncNeedsYou => 'A storage location needs you';

  @override
  String get syncIntro =>
      'With sync, your servers, keys and commands appear on all your devices. Everything is encrypted on this device first. For that you need a master password.';

  @override
  String get syncSetPassword => 'Set master password';

  @override
  String get syncChangePassword => 'Change master password';

  @override
  String get syncPassword => 'Master password';

  @override
  String get syncPasswordRepeat => 'Repeat master password';

  @override
  String get syncPasswordOld => 'Current master password';

  @override
  String get syncPasswordAdvice =>
      'Six random words work best. Nobody can reset it, so write it down on paper.';

  @override
  String get syncPasswordWeak => 'Still too easy to guess';

  @override
  String get syncPasswordGood => 'Good';

  @override
  String get syncPasswordStrong => 'Strong';

  @override
  String get syncPasswordDifferent => 'The two entries differ';

  @override
  String get syncPasswordChanged =>
      'Master password changed. Your other devices will ask for it on the next sync. Save a new backup as well.';

  @override
  String get syncAllDone => 'Everything up to date';

  @override
  String get syncRunning => 'Syncing';

  @override
  String get syncNoPlaces => 'No storage location yet';

  @override
  String get syncNoPlacesHint => 'Your data is only on this device';

  @override
  String get syncWaiting => 'Waiting to sync';

  @override
  String get syncNow => 'Sync now';

  @override
  String syncLastAt(String time) {
    return 'Last at $time';
  }

  @override
  String get syncAddPlace => 'Add storage location';

  @override
  String get syncAddPlaceHint =>
      'Only an encrypted file is kept there. With two locations you are safe even if one fails.';

  @override
  String get syncNewPlace => 'New server or Storage Box';

  @override
  String get syncNewPlaceHint =>
      'Add it as a server first, then choose it here';

  @override
  String get syncRemovePlace => 'Stop syncing here';

  @override
  String get syncRemovePlaceHint =>
      'This applies to all your devices. The encrypted file stays on the server.';

  @override
  String get syncUnreachable => 'Unreachable';

  @override
  String get syncAuthFailed => 'Sign-in rejected';

  @override
  String get syncNoLogin => 'Sign-in missing';

  @override
  String get syncHostKeyUnknown => 'Confirm fingerprint';

  @override
  String get syncHostKeyChanged => 'Fingerprint has changed';

  @override
  String get syncHostKeyChangedHint =>
      'The server identifies itself differently than before. Connect once in the terminal to see what has changed.';

  @override
  String get syncNoFiles => 'No access to files';

  @override
  String get syncPasswordNeeded => 'Different master password';

  @override
  String get syncPasswordNeededHint =>
      'Enter the master password used at this location. It will then apply on this device too.';

  @override
  String get syncNewerApp => 'Update Bitsky on this device';

  @override
  String get syncDamaged => 'File is damaged';

  @override
  String get syncDamagedHint =>
      'The file ~/.bitsky/vault.bin cannot be opened, so it is left untouched. Rename it on the server and the app will create a new one on the next sync.';

  @override
  String get syncFailed => 'Did not work';

  @override
  String get backupSection => 'Backup file';

  @override
  String get backupSave => 'Save backup';

  @override
  String get backupNever => 'For emergencies and for a new device';

  @override
  String backupLast(String date) {
    return 'Last on $date';
  }

  @override
  String get backupSaved =>
      'Saved. You can email the file to yourself, for example. Nobody can read it without the master password.';

  @override
  String get backupOpen => 'Open backup';

  @override
  String get backupOpenHint => 'Adds what is missing and keeps what is newer';

  @override
  String get backupPassword => 'Master password of the backup';

  @override
  String get backupWrong =>
      'The master password is wrong or the file is damaged';

  @override
  String get backupInvalid => 'This is not a Bitsky backup';

  @override
  String get backupDone => 'Backup restored';

  @override
  String get lockSection => 'Security';

  @override
  String get lockTitle => 'App lock';

  @override
  String get lockHint =>
      'Bitsky only opens with your face, fingerprint or device passcode. Connections keep running.';

  @override
  String get lockWhen => 'Lock';

  @override
  String get lockImmediately => 'Immediately when leaving';

  @override
  String get lockMinute => 'After 1 minute';

  @override
  String get lockFiveMinutes => 'After 5 minutes';

  @override
  String get lockStart => 'Only when the app starts';

  @override
  String get lockNoDeviceCode =>
      'First set up a passcode in your device settings';

  @override
  String get lockReason => 'Confirm that it is you';

  @override
  String get lockReasonMac => 'show your servers';

  @override
  String get lockScreenTitle => 'Bitsky is locked';

  @override
  String get unlock => 'Unlock';

  @override
  String get noteUserGuessed => 'No user given, so this was filled in';

  @override
  String get vaultBrokenTitle => 'Your data cannot be opened';

  @override
  String get vaultBrokenBody =>
      'The key for it is missing, or the file is damaged. If you just denied access to the keychain, try again.';

  @override
  String get retry => 'Try again';

  @override
  String get startOver => 'Start over';

  @override
  String get startOverBody =>
      'The app starts empty. The old file stays on the device but is no longer used.';

  @override
  String get aboutSection => 'About Bitsky';

  @override
  String aboutVersion(String version) {
    return 'Version $version';
  }

  @override
  String get aboutPrivacy => 'Privacy';

  @override
  String get aboutPrivacyHint => 'Bitsky collects no data';

  @override
  String get aboutSource => 'Source code';

  @override
  String get aboutSourceHint => 'Bitsky is free and open source';

  @override
  String get aboutLicenses => 'Licenses';

  @override
  String get aboutLicensesHint => 'The free components Bitsky is built from';
}
