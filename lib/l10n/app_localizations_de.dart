// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get navServers => 'Server';

  @override
  String get navTerminal => 'Terminal';

  @override
  String get navCommands => 'Befehle';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get search => 'Suchen';

  @override
  String get addServer => 'Server hinzufügen';

  @override
  String get noServers => 'Noch keine Server';

  @override
  String get noMatches => 'Nichts gefunden';

  @override
  String openTabs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tabs',
      one: '1 Tab',
    );
    return '$_temp0';
  }

  @override
  String get noSessions => 'Keine offene Verbindung';

  @override
  String get noSessionsHint => 'Wähle einen Server, um dich zu verbinden.';

  @override
  String connecting(String name) {
    return 'Verbinde mit $name …';
  }

  @override
  String get disconnected => 'Verbindung beendet';

  @override
  String get reconnect => 'Neu verbinden';

  @override
  String get newTab => 'Neuer Tab';

  @override
  String get closeTab => 'Tab schließen';

  @override
  String get commandSearch => 'Befehl suchen';

  @override
  String get clearSearch => 'Suche leeren';

  @override
  String get allCommands => 'Alle';

  @override
  String get ownCommands => 'Eigene';

  @override
  String get commandAdd => 'Eigener Befehl';

  @override
  String get commandEdit => 'Befehl ändern';

  @override
  String get commandText => 'Befehl';

  @override
  String commandTextHint(String example) {
    return 'Mit $example fragt die App vor dem Einfügen nach einem Wert. Mehrere Befehle verbindest du mit &&.';
  }

  @override
  String get commandHint => 'Erklärung (freiwillig)';

  @override
  String get commandAsk => 'Vor dem Ausführen nachfragen';

  @override
  String get commandAskHint => 'Für Befehle, die etwas ändern oder löschen';

  @override
  String get commandChanges => 'Ändert etwas, die App fragt vorher nach';

  @override
  String get commandForMac =>
      'Dieser Befehl gehört ins Terminal deines Macs, nicht auf den Server.';

  @override
  String get commandNotConnected =>
      'Gerade ist kein Server verbunden. Du kannst den Befehl kopieren.';

  @override
  String get commandInsert => 'Einfügen';

  @override
  String get commandRun => 'Ausführen';

  @override
  String commandConfirm(String server) {
    return 'Auf „$server“ ausführen?';
  }

  @override
  String commandTarget(String server) {
    return 'Geht an: $server';
  }

  @override
  String get commandNoMatches =>
      'Nichts gefunden. Weitere Befehle schaltest du unter „Pakete“ ein.';

  @override
  String get packs => 'Pakete';

  @override
  String get packAlwaysOn => 'Immer eingeschaltet';

  @override
  String packCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Befehle',
      one: '1 Befehl',
    );
    return '$_temp0';
  }

  @override
  String get copy => 'Kopieren';

  @override
  String get copied => 'Kopiert';

  @override
  String get appearance => 'Aussehen';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get terminalAlwaysDark => 'Terminal immer dunkel';

  @override
  String get openSection => 'Offen';

  @override
  String get trust => 'Vertrauen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get hostKeyUnknownTitle => 'Diesem Server vertrauen?';

  @override
  String hostKeyUnknownBody(String host) {
    return 'Du verbindest dich zum ersten Mal mit $host. Vergleiche den Fingerabdruck, wenn du ihn kennst.';
  }

  @override
  String get hostKeyChangedTitle => 'Achtung: Schlüssel geändert';

  @override
  String hostKeyChangedBody(String host) {
    return '$host weist sich mit einem anderen Schlüssel aus als bisher. Das passiert nach einer Neuinstallation, kann aber auch ein Angriff sein. Die Verbindung wurde gestoppt.\n\nHast du den Server selbst neu installiert? Dann kannst du den alten Fingerabdruck beim Server unter „Bearbeiten“ vergessen.';
  }

  @override
  String get failureUnreachable => 'Server nicht erreichbar';

  @override
  String get failureAuth => 'Anmeldung abgelehnt';

  @override
  String get failureOther => 'Verbindung fehlgeschlagen';

  @override
  String get keyLeft => 'Pfeil links';

  @override
  String get keyDown => 'Pfeil runter';

  @override
  String get keyUp => 'Pfeil hoch';

  @override
  String get keyRight => 'Pfeil rechts';

  @override
  String get hideKeyboard => 'Tastatur ausblenden';

  @override
  String get reconnecting => 'Verbindung unterbrochen. Verbinde neu …';

  @override
  String get failureInterrupted => 'Der Server hat die Verbindung getrennt';

  @override
  String get failureBadKey =>
      'Der Schlüssel ist beschädigt oder hat ein fremdes Format';

  @override
  String passwordFor(String name) {
    return 'Passwort für $name';
  }

  @override
  String passphraseFor(String name) {
    return 'Passphrase für $name';
  }

  @override
  String get password => 'Passwort';

  @override
  String get passphrase => 'Passphrase';

  @override
  String get wrongPassword => 'Das Passwort stimmt nicht';

  @override
  String get wrongPassphrase => 'Die Passphrase stimmt nicht';

  @override
  String get passwordRejected => 'Der Server hat das Passwort abgelehnt';

  @override
  String get paneFiles => 'Dateien (SFTP)';

  @override
  String get fieldLogin => 'Anmeldung';

  @override
  String get loginPasswordSaved => 'Passwort gespeichert';

  @override
  String loginKeyNamed(String name) {
    return 'Schlüssel „$name“';
  }

  @override
  String get loginAsked => 'Passwort wird abgefragt';

  @override
  String get statusReady => 'Noch nicht verbunden';

  @override
  String statusConnected(String time) {
    return 'Verbunden seit $time';
  }

  @override
  String statusClosed(String time) {
    return 'Getrennt seit $time';
  }

  @override
  String get statusFailed => 'Nicht verbunden';

  @override
  String get statusConnecting => 'Verbindet …';

  @override
  String get statusReconnecting => 'Verbindet neu …';

  @override
  String get statusWaiting => 'Wartet auf dich';

  @override
  String get thisMac => 'Dieser Mac';

  @override
  String get refresh => 'Neu laden';

  @override
  String get homeFolder => 'Eigener Ordner';

  @override
  String get newFolder => 'Neuer Ordner';

  @override
  String get upload => 'Hochladen';

  @override
  String get download => 'Herunterladen';

  @override
  String uploadFile(String name) {
    return '$name hochladen';
  }

  @override
  String downloadFile(String name) {
    return '$name herunterladen';
  }

  @override
  String moreFor(String name) {
    return 'Mehr zu $name';
  }

  @override
  String get rename => 'Umbenennen';

  @override
  String get editText => 'Bearbeiten';

  @override
  String get emptyFolder => 'Der Ordner ist leer';

  @override
  String get tryAgain => 'Noch einmal versuchen';

  @override
  String get close => 'Schließen';

  @override
  String get dismiss => 'Ausblenden';

  @override
  String today(String time) {
    return 'Heute, $time';
  }

  @override
  String get localFolderFailed => 'Diesen Ordner darf die App nicht lesen';

  @override
  String get nameInvalid => 'Der Name darf keinen Schrägstrich enthalten';

  @override
  String get replace => 'Ersetzen';

  @override
  String replaceTitle(String name) {
    return '„$name“ gibt es dort schon';
  }

  @override
  String get replaceFileBody => 'Die vorhandene Datei wird überschrieben.';

  @override
  String get replaceFolderBody =>
      'Die Ordner werden zusammengeführt. Dateien mit gleichem Namen werden überschrieben, alle anderen bleiben.';

  @override
  String deleteFileTitle(String name) {
    return '„$name“ löschen?';
  }

  @override
  String get deleteFileBody =>
      'Das lässt sich auf dem Server nicht rückgängig machen.';

  @override
  String get deleteFolderBody =>
      'Der Ordner wird mit seinem ganzen Inhalt gelöscht. Das lässt sich auf dem Server nicht rückgängig machen.';

  @override
  String transfersWaiting(int count) {
    return 'noch $count';
  }

  @override
  String get fileNotFound => 'Das gibt es auf dem Server nicht mehr';

  @override
  String get fileDenied => 'Dafür fehlen dir auf dem Server die Rechte';

  @override
  String get fileExists => 'Unter diesem Namen gibt es schon etwas';

  @override
  String get fileChanged => 'Die Datei wurde inzwischen geändert';

  @override
  String get fileChangedBody =>
      'Jemand oder ein Programm auf dem Server hat sie nach dem Öffnen geändert. Überschreiben verwirft diese Änderung.';

  @override
  String get overwrite => 'Überschreiben';

  @override
  String get fileNotText =>
      'Das ist keine Textdatei, oder sie ist zu groß zum Bearbeiten';

  @override
  String get fileUnsupported =>
      'Dieser Server bietet keinen Zugriff auf Dateien an (SFTP)';

  @override
  String get fileLost => 'Keine Verbindung zum Server';

  @override
  String get fileOther => 'Das hat nicht geklappt';

  @override
  String get saved => 'Gesichert';

  @override
  String get discard => 'Verwerfen';

  @override
  String get discardTitle => 'Änderungen verwerfen?';

  @override
  String get discardBody => 'Du hast noch nicht gesichert.';

  @override
  String get mixedLineBreaks =>
      'Diese Datei hat gemischte Zeilenenden. Beim Sichern werden sie vereinheitlicht.';

  @override
  String get failureInterruptedHint =>
      'Nach falschen Anmeldungen sperren viele Server für kurze Zeit. Warte einen Moment und versuche es dann noch einmal.';

  @override
  String importWithJump(String name) {
    return 'über $name';
  }

  @override
  String importWithPorts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Ports',
      one: '1 Port',
    );
    return '$_temp0';
  }

  @override
  String get panePorts => 'Ports';

  @override
  String get portAdd => 'Port weiterleiten';

  @override
  String get portEdit => 'Weiterleitung ändern';

  @override
  String get portsEmpty => 'Noch keine Weiterleitung';

  @override
  String get portsEmptyHint =>
      'Öffne eine Webseite oder Datenbank des Servers auf diesem Gerät, als liefe sie hier.';

  @override
  String get portsBackgroundHint =>
      'Weiterleitungen laufen nur, solange die App offen ist.';

  @override
  String get portDialogHint =>
      'Der Dienst des Servers ist danach auf diesem Gerät unter 127.0.0.1 erreichbar, und nur hier.';

  @override
  String get portRemote => 'Port auf dem Server';

  @override
  String get portLocal => 'Port auf diesem Gerät';

  @override
  String get portHost => 'Adresse, vom Server aus gesehen';

  @override
  String get portHostHint => '„localhost“ ist der Server selbst.';

  @override
  String get portName => 'Name (freiwillig)';

  @override
  String portOpen(String address) {
    return 'Offen unter $address';
  }

  @override
  String get portOff => 'Aus';

  @override
  String get portWaiting => 'Startet, sobald der Server verbunden ist';

  @override
  String get portCopy => 'Adresse kopieren';

  @override
  String portCopied(String address) {
    return '$address kopiert';
  }

  @override
  String portInUse(int port) {
    return 'Port $port ist auf diesem Gerät schon belegt. Wähle einen anderen.';
  }

  @override
  String portNotAllowed(int port) {
    return 'Port $port ist auf diesem Gerät gesperrt. Nimm einen ab 1024.';
  }

  @override
  String get portDenied =>
      'Der Server erlaubt keine Weiterleitung (AllowTcpForwarding).';

  @override
  String portNoAnswer(String target) {
    return 'Auf $target hat nichts geantwortet. Läuft der Dienst?';
  }

  @override
  String get portOther => 'Die Weiterleitung hat nicht geklappt';

  @override
  String get fieldJump => 'Verbinden über';

  @override
  String get jumpDirect => 'Direkt';

  @override
  String get fieldJumpHint =>
      'Zuerst verbindet sich die App mit diesem Server und von dort aus weiter.';

  @override
  String deleteServerJump(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Server werden',
      one: 'Ein Server wird',
    );
    return '$_temp0 bisher über diesen erreicht und danach direkt verbunden.';
  }

  @override
  String get failureForwarding => 'Der Sprungserver leitet nicht weiter';

  @override
  String failureForwardingHint(String name) {
    return 'Beim Weg zu „$name“ hat der Sprungserver die Weiterleitung abgelehnt. Dort muss „AllowTcpForwarding yes“ eingestellt sein.';
  }

  @override
  String failureAtJump(String name) {
    return 'Betrifft den Sprungserver „$name“.';
  }

  @override
  String get passwordPromptHint =>
      'Meldest du dich mit einem Schlüssel an? Dann trage ihn unter „Server bearbeiten“ ein.';

  @override
  String get passphrasePromptHint =>
      'Dieser Schlüssel ist mit einer eigenen Passphrase geschützt. Das ist nicht das Passwort des Servers.';

  @override
  String failureAuthHint(String user) {
    return 'Der Server lässt den Benutzer „$user“ mit diesem Schlüssel nicht herein. Prüfe, ob der Benutzer stimmt und ob es der richtige Schlüssel ist.';
  }

  @override
  String get rememberSecret => 'Merken';

  @override
  String get connect => 'Verbinden';

  @override
  String get show => 'Anzeigen';

  @override
  String get hide => 'Verbergen';

  @override
  String get open => 'Öffnen';

  @override
  String get save => 'Sichern';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get delete => 'Löschen';

  @override
  String get add => 'Hinzufügen';

  @override
  String get more => 'Mehr';

  @override
  String get newServer => 'Neuer Server';

  @override
  String get editServer => 'Server bearbeiten';

  @override
  String get fieldIcon => 'Symbol';

  @override
  String get fieldName => 'Name';

  @override
  String get fieldNameHint => 'Leer lassen, dann steht hier die Adresse';

  @override
  String get fieldGroup => 'Gruppe';

  @override
  String get fieldHost => 'Adresse';

  @override
  String get fieldPort => 'Port';

  @override
  String get fieldUser => 'Benutzer';

  @override
  String get fieldRequired => 'Fehlt noch';

  @override
  String get fieldHostInvalid => 'Ohne Leerzeichen, nur die Adresse';

  @override
  String get fieldPortInvalid => '1 bis 65535';

  @override
  String get loginPassword => 'Passwort';

  @override
  String get loginKey => 'Schlüssel';

  @override
  String get passwordOptional =>
      'Leer lassen, dann fragt die App beim Verbinden';

  @override
  String get passwordKept => 'Gespeichert. Leer lassen, um es zu behalten';

  @override
  String get keyChoose => 'Schlüssel wählen';

  @override
  String get keyNone => 'Noch kein Schlüssel gespeichert';

  @override
  String get tmuxTitle => 'Mit tmux weiterlaufen';

  @override
  String get tmuxHint =>
      'Reißt die Verbindung ab, läuft deine Sitzung auf dem Server weiter. Dafür muss dort tmux installiert sein.';

  @override
  String get forgetHostKey => 'Fingerabdruck vergessen';

  @override
  String get forgetHostKeyBody =>
      'Beim nächsten Verbinden zeigt die App den neuen Fingerabdruck und fragt dich. Mach das nur, wenn du weißt, warum er sich geändert hat.';

  @override
  String get forget => 'Vergessen';

  @override
  String get forgotHostKey => 'Fingerabdruck vergessen';

  @override
  String deleteServerTitle(String name) {
    return '$name löschen?';
  }

  @override
  String get deleteServerBody =>
      'Der Eintrag und seine Anmeldung werden aus der App gelöscht. Auf dem Server selbst ändert sich nichts.';

  @override
  String get keysTitle => 'Schlüssel';

  @override
  String get keysHint =>
      'Private SSH-Schlüssel, verschlüsselt auf diesem Gerät';

  @override
  String get keyAdd => 'Schlüssel hinzufügen';

  @override
  String get keyCreate => 'Neuen Schlüssel erstellen';

  @override
  String get keyCreatePrivate =>
      'Bleibt hier: verschlüsselt in dieser App auf diesem Gerät. Du gibst ihn nie weiter.';

  @override
  String get keyCreatePublic =>
      'Kommt auf den Server. Er ist nicht geheim. Nach dem Erstellen kannst du ihn kopieren.';

  @override
  String get keyCreated => 'Schlüssel ist fertig';

  @override
  String get publicKey => 'Öffentlicher Schlüssel';

  @override
  String get publicKeyHint =>
      'Der Server muss diesen Schlüssel kennen, sonst lehnt er dich ab. Verbinde dich wie bisher, füge den Befehl im Terminal ein und drücke Enter. Er ergänzt die Datei ~/.ssh/authorized_keys.';

  @override
  String get publicKeyCopyCommand => 'Befehl für den Server kopieren';

  @override
  String get publicKeyCopy => 'Nur den Schlüssel kopieren';

  @override
  String get create => 'Erstellen';

  @override
  String get done => 'Fertig';

  @override
  String get keyFromFile => 'Aus Datei laden';

  @override
  String get keyPath => 'Oder Pfad eingeben';

  @override
  String get keyPathNotFound => 'Diese Datei gibt es nicht';

  @override
  String get keyPathLoad => 'Laden';

  @override
  String get keyPem => 'Privater Schlüssel';

  @override
  String get keyPemHint => 'Beginnt mit -----BEGIN';

  @override
  String get keyInvalid => 'Das ist kein unterstützter privater Schlüssel';

  @override
  String get keyLocked => 'Mit Passphrase geschützt';

  @override
  String get keyPassphraseHint =>
      'Leer lassen, dann fragt die App beim Verbinden';

  @override
  String keyUsedBy(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Von $count Servern benutzt',
      one: 'Von 1 Server benutzt',
      zero: 'Nicht benutzt',
    );
    return '$_temp0';
  }

  @override
  String deleteKeyTitle(String name) {
    return '$name löschen?';
  }

  @override
  String deleteKeyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Server benutzen diesen Schlüssel und fragen danach nach einem Passwort.',
      one: '1 Server benutzt diesen Schlüssel und fragt danach nach einem Passwort.',
      zero: 'Kein Server benutzt diesen Schlüssel.',
    );
    return '$_temp0 Das lässt sich nicht rückgängig machen.';
  }

  @override
  String get dataSection => 'Daten';

  @override
  String get importTitle => 'Importieren';

  @override
  String get importHint => 'Server aus anderen Programmen übernehmen';

  @override
  String get importTermiusHint => 'Server, Passwörter und Schlüssel';

  @override
  String get importTermiusFilesHint =>
      'export.json und Schlüssel zusammen auswählen';

  @override
  String get importTermiusHelp =>
      'Termius hat keinen eigenen Export. Das freie Programm termius-export liest deine Daten auf diesem Mac aus und schickt nichts ins Internet. Zum Starten brauchst du uv.';

  @override
  String get importTermiusStep1 =>
      'Beende Termius. Kopiere den Befehl und führe ihn im Terminal aus.';

  @override
  String get importTermiusStep2 =>
      'Der Mac fragt nach dem Schlüsselbund. Gib dein Mac-Passwort ein und klicke auf „Erlauben“.';

  @override
  String get importTermiusStep3 =>
      'Wähle hier den neuen Ordner termius-export aus.';

  @override
  String get importTermiusWarning =>
      'In dem Ordner stehen deine Passwörter und Schlüssel offen lesbar. Lösche ihn gleich nach dem Import.';

  @override
  String get copyCommand => 'Befehl kopieren';

  @override
  String get chooseFolder => 'Ordner wählen';

  @override
  String get importLoginAdded => 'Fehlendes wird ergänzt';

  @override
  String get importLoginReplaced => 'Anmeldung wird ersetzt';

  @override
  String importLooseKeys(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weitere Schlüssel',
      one: '1 weiterer Schlüssel',
    );
    return '$_temp0';
  }

  @override
  String importConfirmKeys(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Schlüssel übernehmen',
      one: '1 Schlüssel übernehmen',
    );
    return '$_temp0';
  }

  @override
  String importDoneKeys(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Schlüssel übernommen',
      one: '1 Schlüssel übernommen',
    );
    return '$_temp0';
  }

  @override
  String get importTabbyHint => 'Datei config.yaml';

  @override
  String get importSshFolderHint =>
      'Im Ordner .ssh einfach auf „Öffnen“ klicken';

  @override
  String get importSshFilesHint =>
      'config, Schlüssel und known_hosts zusammen auswählen';

  @override
  String get importOther => 'Andere Datei';

  @override
  String get importOtherHint => 'Wird automatisch erkannt';

  @override
  String get importFailed =>
      'Darin wurden keine Server gefunden. Prüfe, ob es die richtige Datei ist.';

  @override
  String get importOpenVault => 'Tabby-Tresor öffnen';

  @override
  String get importOpenVaultHint => 'Übernimmt auch die Passwörter';

  @override
  String get importVaultPassword => 'Tresor-Passwort aus Tabby';

  @override
  String get importAllLocked =>
      'Diese Datei ist ganz verschlüsselt. Öffne zuerst den Tresor.';

  @override
  String get importNothing => 'Keine Server gefunden';

  @override
  String get importAddKeys => 'Schlüsseldateien hinzufügen';

  @override
  String importAddKeysHint(String names) {
    return 'Es fehlen: $names';
  }

  @override
  String importWithKey(String name) {
    return 'Schlüssel $name';
  }

  @override
  String get importWithPassword => 'mit Passwort';

  @override
  String importKeyMissing(String name) {
    return 'Schlüssel $name fehlt';
  }

  @override
  String get importExists => 'schon vorhanden';

  @override
  String importNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Hinweise',
      one: '1 Hinweis',
    );
    return '$_temp0';
  }

  @override
  String importConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Server übernehmen',
      one: '1 Server übernehmen',
    );
    return '$_temp0';
  }

  @override
  String importDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Server übernommen',
      one: '1 Server übernommen',
    );
    return '$_temp0';
  }

  @override
  String get noteJumpHost =>
      'Sprungserver nicht gefunden oder mehrere hintereinander';

  @override
  String get notePortForwarding =>
      'Nur Weiterleitungen vom Server auf dieses Gerät werden übernommen';

  @override
  String get noteProxy => 'Proxy wird nicht unterstützt';

  @override
  String get noteNoHost => 'Übersprungen, weil die Adresse fehlt';

  @override
  String get noteNotSsh => 'Übersprungen, weil es keine SSH-Verbindung ist';

  @override
  String get noteInclude => 'Eingebundene Datei liegt außerhalb der Auswahl';

  @override
  String get noteMatch => 'Match-Block wird nicht ausgewertet';

  @override
  String get noteKeyUnusable => 'Schlüssel hat ein fremdes Format';

  @override
  String get importCsv => 'Tabelle (CSV)';

  @override
  String get importCsvHint => 'Eine Zeile je Server, zum Beispiel aus Excel';

  @override
  String get importMore => 'Weitere Programme';

  @override
  String get importExperimental => 'experimentell';

  @override
  String get importMoreHint =>
      'Mit nachgebauten Beispielen getestet, nicht mit echten Dateien aus jedem Programm. Sieh dir die Vorschau deshalb genau an.';

  @override
  String get importElectermHint => 'Lesezeichen als .json exportieren';

  @override
  String get importFileZillaHint => 'Datei → Exportieren, nur SFTP-Server';

  @override
  String get importITermHint => 'Profile als JSON sichern, die ssh starten';

  @override
  String get importMobaHint => 'Sitzungen als .mxtsessions exportieren';

  @override
  String get importMRemoteHint => 'Datei confCons.xml';

  @override
  String get importPuttyHint =>
      'In regedit HKEY_CURRENT_USER\\Software\\SimonTatham exportieren. Schlüssel (.ppk) gleich mit auswählen';

  @override
  String get importRemminaHint => 'Dateien aus ~/.local/share/remmina';

  @override
  String get importCrtHint => 'Tools → Export Settings, als .xml';

  @override
  String get importWindowsTerminalHint =>
      'settings.json mit Profilen, die ssh starten';

  @override
  String get importWinScpHint => 'Konfiguration exportieren (WinSCP.ini)';

  @override
  String get importXshellHint =>
      'Datei → Exportieren (.xts) oder einzelne .xsh';

  @override
  String get notePasswordLocked =>
      'Passwort ist verschlüsselt. Die App fragt beim ersten Verbinden danach';

  @override
  String get noteFileEncrypted =>
      'Die Datei ist ganz verschlüsselt. Sichere sie im Programm einmal ohne Verschlüsselung';

  @override
  String get csvColumns => 'Spalten zuordnen';

  @override
  String get csvColumnsHint => 'Falls etwas falsch erkannt wurde';

  @override
  String get csvHostMissing => 'Wähle, in welcher Spalte die Adresse steht';

  @override
  String get csvNoColumn => 'Nicht vorhanden';

  @override
  String csvColumn(int number) {
    return 'Spalte $number';
  }

  @override
  String get csvHost => 'Adresse';

  @override
  String get csvName => 'Name';

  @override
  String get csvPort => 'Port';

  @override
  String get csvUser => 'Benutzer';

  @override
  String get csvPassword => 'Passwort';

  @override
  String get csvGroup => 'Gruppe';

  @override
  String get syncTitle => 'Abgleich und Sicherung';

  @override
  String get syncHint => 'Gleicher Stand auf allen Geräten';

  @override
  String get syncNeedsYou => 'Ein Speicherort braucht dich';

  @override
  String get syncIntro =>
      'Mit dem Abgleich siehst du deine Server, Schlüssel und Befehle auf allen Geräten. Alles wird vorher auf diesem Gerät verschlüsselt. Dafür brauchst du ein Hauptpasswort.';

  @override
  String get syncSetPassword => 'Hauptpasswort festlegen';

  @override
  String get syncChangePassword => 'Hauptpasswort ändern';

  @override
  String get syncPassword => 'Hauptpasswort';

  @override
  String get syncPasswordRepeat => 'Hauptpasswort wiederholen';

  @override
  String get syncPasswordOld => 'Bisheriges Hauptpasswort';

  @override
  String get syncPasswordAdvice =>
      'Am besten sechs zufällige Wörter. Niemand kann es zurücksetzen, schreib es deshalb auf Papier.';

  @override
  String get syncPasswordWeak => 'Noch zu leicht zu erraten';

  @override
  String get syncPasswordGood => 'Gut';

  @override
  String get syncPasswordStrong => 'Stark';

  @override
  String get syncPasswordDifferent => 'Die beiden Eingaben sind verschieden';

  @override
  String get syncPasswordChanged =>
      'Hauptpasswort geändert. Deine anderen Geräte fragen beim nächsten Abgleich danach. Speichere auch eine neue Sicherung.';

  @override
  String get syncAllDone => 'Alles aktuell';

  @override
  String get syncRunning => 'Wird abgeglichen';

  @override
  String get syncNoPlaces => 'Noch kein Speicherort';

  @override
  String get syncNoPlacesHint => 'Deine Daten liegen nur auf diesem Gerät';

  @override
  String get syncWaiting => 'Wartet auf den Abgleich';

  @override
  String get syncNow => 'Jetzt abgleichen';

  @override
  String syncLastAt(String time) {
    return 'Zuletzt um $time';
  }

  @override
  String get syncAddPlace => 'Speicherort hinzufügen';

  @override
  String get syncAddPlaceHint =>
      'Dort liegt nur eine verschlüsselte Datei. Mit zwei Orten bist du auch sicher, wenn einer ausfällt.';

  @override
  String get syncNewPlace => 'Neuer Server oder Storage Box';

  @override
  String get syncNewPlaceHint =>
      'Zuerst als Server anlegen, dann hier auswählen';

  @override
  String get syncRemovePlace => 'Hier nicht mehr abgleichen';

  @override
  String get syncRemovePlaceHint =>
      'Das gilt für alle deine Geräte. Die verschlüsselte Datei auf dem Server bleibt liegen.';

  @override
  String get syncUnreachable => 'Nicht erreichbar';

  @override
  String get syncAuthFailed => 'Anmeldung abgelehnt';

  @override
  String get syncNoLogin => 'Anmeldung fehlt';

  @override
  String get syncHostKeyUnknown => 'Fingerabdruck bestätigen';

  @override
  String get syncHostKeyChanged => 'Fingerabdruck hat sich geändert';

  @override
  String get syncHostKeyChangedHint =>
      'Der Server weist sich anders aus als bisher. Verbinde dich einmal im Terminal, dort siehst du, was sich geändert hat.';

  @override
  String get syncNoFiles => 'Kein Zugriff auf Dateien';

  @override
  String get syncPasswordNeeded => 'Anderes Hauptpasswort';

  @override
  String get syncPasswordNeededHint =>
      'Gib das Hauptpasswort ein, das an diesem Speicherort gilt. Danach gilt es auch auf diesem Gerät.';

  @override
  String get syncNewerApp => 'Aktualisiere Bitsky auf diesem Gerät';

  @override
  String get syncDamaged => 'Datei ist beschädigt';

  @override
  String get syncDamagedHint =>
      'Die Datei ~/.bitsky/vault.bin lässt sich nicht öffnen und bleibt deshalb unberührt. Benenne sie auf dem Server um, dann legt die App beim nächsten Abgleich eine neue an.';

  @override
  String get syncFailed => 'Hat nicht geklappt';

  @override
  String get backupSection => 'Sicherungsdatei';

  @override
  String get backupSave => 'Sicherung speichern';

  @override
  String get backupNever => 'Für den Notfall und für ein neues Gerät';

  @override
  String backupLast(String date) {
    return 'Zuletzt am $date';
  }

  @override
  String get backupSaved =>
      'Gespeichert. Schick dir die Datei zum Beispiel per Mail. Ohne Hauptpasswort kann sie niemand lesen.';

  @override
  String get backupOpen => 'Sicherung öffnen';

  @override
  String get backupOpenHint => 'Fehlendes kommt dazu, Neueres bleibt';

  @override
  String get backupPassword => 'Hauptpasswort der Sicherung';

  @override
  String get backupWrong =>
      'Das Hauptpasswort stimmt nicht, oder die Datei ist beschädigt';

  @override
  String get backupInvalid => 'Das ist keine Sicherung von Bitsky';

  @override
  String get backupDone => 'Sicherung übernommen';

  @override
  String get lockSection => 'Sicherheit';

  @override
  String get lockTitle => 'App-Sperre';

  @override
  String get lockHint =>
      'Bitsky öffnet sich nur mit Gesicht, Fingerabdruck oder dem Code des Geräts. Verbindungen laufen weiter.';

  @override
  String get lockWhen => 'Sperren';

  @override
  String get lockImmediately => 'Sofort beim Verlassen';

  @override
  String get lockMinute => 'Nach 1 Minute';

  @override
  String get lockFiveMinutes => 'Nach 5 Minuten';

  @override
  String get lockStart => 'Nur beim Start der App';

  @override
  String get lockNoDeviceCode =>
      'Richte zuerst in den Einstellungen deines Geräts einen Code ein';

  @override
  String get lockReason => 'Bestätige, dass du es bist';

  @override
  String get lockReasonMac => 'deine Server anzuzeigen';

  @override
  String get lockScreenTitle => 'Bitsky ist gesperrt';

  @override
  String get unlock => 'Entsperren';

  @override
  String get noteUserGuessed => 'Kein Benutzer angegeben, deshalb eingetragen';

  @override
  String get vaultBrokenTitle => 'Deine Daten lassen sich nicht öffnen';

  @override
  String get vaultBrokenBody =>
      'Der Schlüssel dazu fehlt, oder die Datei ist beschädigt. Hast du gerade den Zugriff auf den Schlüsselbund abgelehnt, dann versuche es noch einmal.';

  @override
  String get retry => 'Noch einmal versuchen';

  @override
  String get startOver => 'Neu anfangen';

  @override
  String get startOverBody =>
      'Die App beginnt leer. Die alte Datei bleibt auf dem Gerät liegen, wird aber nicht mehr benutzt.';

  @override
  String get aboutSection => 'Über Bitsky';

  @override
  String aboutVersion(String version) {
    return 'Version $version';
  }

  @override
  String get aboutPrivacy => 'Datenschutz';

  @override
  String get aboutPrivacyHint => 'Bitsky sammelt keine Daten';

  @override
  String get aboutSource => 'Quellcode';

  @override
  String get aboutSourceHint => 'Bitsky ist frei und quelloffen';

  @override
  String get aboutLicenses => 'Lizenzen';

  @override
  String get aboutLicensesHint =>
      'Die freien Bausteine, aus denen Bitsky besteht';
}
