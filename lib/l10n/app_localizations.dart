import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('tr'),
  ];

  /// No description provided for @navServers.
  ///
  /// In de, this message translates to:
  /// **'Server'**
  String get navServers;

  /// No description provided for @navTerminal.
  ///
  /// In de, this message translates to:
  /// **'Terminal'**
  String get navTerminal;

  /// No description provided for @navCommands.
  ///
  /// In de, this message translates to:
  /// **'Befehle'**
  String get navCommands;

  /// No description provided for @navSettings.
  ///
  /// In de, this message translates to:
  /// **'Einstellungen'**
  String get navSettings;

  /// No description provided for @search.
  ///
  /// In de, this message translates to:
  /// **'Suchen'**
  String get search;

  /// No description provided for @addServer.
  ///
  /// In de, this message translates to:
  /// **'Server hinzufügen'**
  String get addServer;

  /// No description provided for @noServers.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Server'**
  String get noServers;

  /// No description provided for @noMatches.
  ///
  /// In de, this message translates to:
  /// **'Nichts gefunden'**
  String get noMatches;

  /// No description provided for @openTabs.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Tab} other{{count} Tabs}}'**
  String openTabs(int count);

  /// No description provided for @noSessions.
  ///
  /// In de, this message translates to:
  /// **'Keine offene Verbindung'**
  String get noSessions;

  /// No description provided for @noSessionsHint.
  ///
  /// In de, this message translates to:
  /// **'Wähle einen Server, um dich zu verbinden.'**
  String get noSessionsHint;

  /// No description provided for @connecting.
  ///
  /// In de, this message translates to:
  /// **'Verbinde mit {name} …'**
  String connecting(String name);

  /// No description provided for @disconnected.
  ///
  /// In de, this message translates to:
  /// **'Verbindung beendet'**
  String get disconnected;

  /// No description provided for @reconnect.
  ///
  /// In de, this message translates to:
  /// **'Neu verbinden'**
  String get reconnect;

  /// No description provided for @newTab.
  ///
  /// In de, this message translates to:
  /// **'Neuer Tab'**
  String get newTab;

  /// No description provided for @closeTab.
  ///
  /// In de, this message translates to:
  /// **'Tab schließen'**
  String get closeTab;

  /// No description provided for @commandSearch.
  ///
  /// In de, this message translates to:
  /// **'Befehl suchen'**
  String get commandSearch;

  /// No description provided for @clearSearch.
  ///
  /// In de, this message translates to:
  /// **'Suche leeren'**
  String get clearSearch;

  /// No description provided for @allCommands.
  ///
  /// In de, this message translates to:
  /// **'Alle'**
  String get allCommands;

  /// No description provided for @ownCommands.
  ///
  /// In de, this message translates to:
  /// **'Eigene'**
  String get ownCommands;

  /// No description provided for @commandAdd.
  ///
  /// In de, this message translates to:
  /// **'Eigener Befehl'**
  String get commandAdd;

  /// No description provided for @commandEdit.
  ///
  /// In de, this message translates to:
  /// **'Befehl ändern'**
  String get commandEdit;

  /// No description provided for @commandText.
  ///
  /// In de, this message translates to:
  /// **'Befehl'**
  String get commandText;

  /// No description provided for @commandTextHint.
  ///
  /// In de, this message translates to:
  /// **'Mit {example} fragt die App vor dem Einfügen nach einem Wert. Mehrere Befehle verbindest du mit &&.'**
  String commandTextHint(String example);

  /// No description provided for @commandHint.
  ///
  /// In de, this message translates to:
  /// **'Erklärung (freiwillig)'**
  String get commandHint;

  /// No description provided for @commandAsk.
  ///
  /// In de, this message translates to:
  /// **'Vor dem Ausführen nachfragen'**
  String get commandAsk;

  /// No description provided for @commandAskHint.
  ///
  /// In de, this message translates to:
  /// **'Für Befehle, die etwas ändern oder löschen'**
  String get commandAskHint;

  /// No description provided for @commandChanges.
  ///
  /// In de, this message translates to:
  /// **'Ändert etwas, die App fragt vorher nach'**
  String get commandChanges;

  /// No description provided for @commandForMac.
  ///
  /// In de, this message translates to:
  /// **'Dieser Befehl gehört ins Terminal deines Macs, nicht auf den Server.'**
  String get commandForMac;

  /// No description provided for @commandNotConnected.
  ///
  /// In de, this message translates to:
  /// **'Gerade ist kein Server verbunden. Du kannst den Befehl kopieren.'**
  String get commandNotConnected;

  /// No description provided for @commandInsert.
  ///
  /// In de, this message translates to:
  /// **'Einfügen'**
  String get commandInsert;

  /// No description provided for @commandRun.
  ///
  /// In de, this message translates to:
  /// **'Ausführen'**
  String get commandRun;

  /// No description provided for @commandConfirm.
  ///
  /// In de, this message translates to:
  /// **'Auf „{server}“ ausführen?'**
  String commandConfirm(String server);

  /// No description provided for @commandTarget.
  ///
  /// In de, this message translates to:
  /// **'Geht an: {server}'**
  String commandTarget(String server);

  /// No description provided for @commandNoMatches.
  ///
  /// In de, this message translates to:
  /// **'Nichts gefunden. Weitere Befehle schaltest du unter „Pakete“ ein.'**
  String get commandNoMatches;

  /// No description provided for @packs.
  ///
  /// In de, this message translates to:
  /// **'Pakete'**
  String get packs;

  /// No description provided for @packAlwaysOn.
  ///
  /// In de, this message translates to:
  /// **'Immer eingeschaltet'**
  String get packAlwaysOn;

  /// No description provided for @packCount.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Befehl} other{{count} Befehle}}'**
  String packCount(int count);

  /// No description provided for @copy.
  ///
  /// In de, this message translates to:
  /// **'Kopieren'**
  String get copy;

  /// No description provided for @copied.
  ///
  /// In de, this message translates to:
  /// **'Kopiert'**
  String get copied;

  /// No description provided for @appearance.
  ///
  /// In de, this message translates to:
  /// **'Aussehen'**
  String get appearance;

  /// No description provided for @themeSystem.
  ///
  /// In de, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In de, this message translates to:
  /// **'Hell'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In de, this message translates to:
  /// **'Dunkel'**
  String get themeDark;

  /// No description provided for @terminalAlwaysDark.
  ///
  /// In de, this message translates to:
  /// **'Terminal immer dunkel'**
  String get terminalAlwaysDark;

  /// No description provided for @openSection.
  ///
  /// In de, this message translates to:
  /// **'Offen'**
  String get openSection;

  /// No description provided for @trust.
  ///
  /// In de, this message translates to:
  /// **'Vertrauen'**
  String get trust;

  /// No description provided for @cancel.
  ///
  /// In de, this message translates to:
  /// **'Abbrechen'**
  String get cancel;

  /// No description provided for @hostKeyUnknownTitle.
  ///
  /// In de, this message translates to:
  /// **'Diesem Server vertrauen?'**
  String get hostKeyUnknownTitle;

  /// No description provided for @hostKeyUnknownBody.
  ///
  /// In de, this message translates to:
  /// **'Du verbindest dich zum ersten Mal mit {host}. Vergleiche den Fingerabdruck, wenn du ihn kennst.'**
  String hostKeyUnknownBody(String host);

  /// No description provided for @hostKeyChangedTitle.
  ///
  /// In de, this message translates to:
  /// **'Achtung: Schlüssel geändert'**
  String get hostKeyChangedTitle;

  /// No description provided for @hostKeyChangedBody.
  ///
  /// In de, this message translates to:
  /// **'{host} weist sich mit einem anderen Schlüssel aus als bisher. Das passiert nach einer Neuinstallation, kann aber auch ein Angriff sein. Die Verbindung wurde gestoppt.\n\nHast du den Server selbst neu installiert? Dann kannst du den alten Fingerabdruck beim Server unter „Bearbeiten“ vergessen.'**
  String hostKeyChangedBody(String host);

  /// No description provided for @failureUnreachable.
  ///
  /// In de, this message translates to:
  /// **'Server nicht erreichbar'**
  String get failureUnreachable;

  /// No description provided for @failureAuth.
  ///
  /// In de, this message translates to:
  /// **'Anmeldung abgelehnt'**
  String get failureAuth;

  /// No description provided for @failureOther.
  ///
  /// In de, this message translates to:
  /// **'Verbindung fehlgeschlagen'**
  String get failureOther;

  /// No description provided for @keyLeft.
  ///
  /// In de, this message translates to:
  /// **'Pfeil links'**
  String get keyLeft;

  /// No description provided for @keyDown.
  ///
  /// In de, this message translates to:
  /// **'Pfeil runter'**
  String get keyDown;

  /// No description provided for @keyUp.
  ///
  /// In de, this message translates to:
  /// **'Pfeil hoch'**
  String get keyUp;

  /// No description provided for @keyRight.
  ///
  /// In de, this message translates to:
  /// **'Pfeil rechts'**
  String get keyRight;

  /// No description provided for @hideKeyboard.
  ///
  /// In de, this message translates to:
  /// **'Tastatur ausblenden'**
  String get hideKeyboard;

  /// No description provided for @reconnecting.
  ///
  /// In de, this message translates to:
  /// **'Verbindung unterbrochen. Verbinde neu …'**
  String get reconnecting;

  /// No description provided for @failureInterrupted.
  ///
  /// In de, this message translates to:
  /// **'Der Server hat die Verbindung getrennt'**
  String get failureInterrupted;

  /// No description provided for @failureBadKey.
  ///
  /// In de, this message translates to:
  /// **'Der Schlüssel ist beschädigt oder hat ein fremdes Format'**
  String get failureBadKey;

  /// No description provided for @passwordFor.
  ///
  /// In de, this message translates to:
  /// **'Passwort für {name}'**
  String passwordFor(String name);

  /// No description provided for @passphraseFor.
  ///
  /// In de, this message translates to:
  /// **'Passphrase für {name}'**
  String passphraseFor(String name);

  /// No description provided for @password.
  ///
  /// In de, this message translates to:
  /// **'Passwort'**
  String get password;

  /// No description provided for @passphrase.
  ///
  /// In de, this message translates to:
  /// **'Passphrase'**
  String get passphrase;

  /// No description provided for @wrongPassword.
  ///
  /// In de, this message translates to:
  /// **'Das Passwort stimmt nicht'**
  String get wrongPassword;

  /// No description provided for @wrongPassphrase.
  ///
  /// In de, this message translates to:
  /// **'Die Passphrase stimmt nicht'**
  String get wrongPassphrase;

  /// No description provided for @passwordRejected.
  ///
  /// In de, this message translates to:
  /// **'Der Server hat das Passwort abgelehnt'**
  String get passwordRejected;

  /// No description provided for @paneFiles.
  ///
  /// In de, this message translates to:
  /// **'Dateien (SFTP)'**
  String get paneFiles;

  /// No description provided for @fieldLogin.
  ///
  /// In de, this message translates to:
  /// **'Anmeldung'**
  String get fieldLogin;

  /// No description provided for @loginPasswordSaved.
  ///
  /// In de, this message translates to:
  /// **'Passwort gespeichert'**
  String get loginPasswordSaved;

  /// No description provided for @loginKeyNamed.
  ///
  /// In de, this message translates to:
  /// **'Schlüssel „{name}“'**
  String loginKeyNamed(String name);

  /// No description provided for @loginAsked.
  ///
  /// In de, this message translates to:
  /// **'Passwort wird abgefragt'**
  String get loginAsked;

  /// No description provided for @statusReady.
  ///
  /// In de, this message translates to:
  /// **'Noch nicht verbunden'**
  String get statusReady;

  /// No description provided for @statusConnected.
  ///
  /// In de, this message translates to:
  /// **'Verbunden seit {time}'**
  String statusConnected(String time);

  /// No description provided for @statusClosed.
  ///
  /// In de, this message translates to:
  /// **'Getrennt seit {time}'**
  String statusClosed(String time);

  /// No description provided for @statusFailed.
  ///
  /// In de, this message translates to:
  /// **'Nicht verbunden'**
  String get statusFailed;

  /// No description provided for @statusConnecting.
  ///
  /// In de, this message translates to:
  /// **'Verbindet …'**
  String get statusConnecting;

  /// No description provided for @statusReconnecting.
  ///
  /// In de, this message translates to:
  /// **'Verbindet neu …'**
  String get statusReconnecting;

  /// No description provided for @statusWaiting.
  ///
  /// In de, this message translates to:
  /// **'Wartet auf dich'**
  String get statusWaiting;

  /// No description provided for @thisMac.
  ///
  /// In de, this message translates to:
  /// **'Dieser Mac'**
  String get thisMac;

  /// No description provided for @refresh.
  ///
  /// In de, this message translates to:
  /// **'Neu laden'**
  String get refresh;

  /// No description provided for @homeFolder.
  ///
  /// In de, this message translates to:
  /// **'Eigener Ordner'**
  String get homeFolder;

  /// No description provided for @newFolder.
  ///
  /// In de, this message translates to:
  /// **'Neuer Ordner'**
  String get newFolder;

  /// No description provided for @upload.
  ///
  /// In de, this message translates to:
  /// **'Hochladen'**
  String get upload;

  /// No description provided for @download.
  ///
  /// In de, this message translates to:
  /// **'Herunterladen'**
  String get download;

  /// No description provided for @uploadFile.
  ///
  /// In de, this message translates to:
  /// **'{name} hochladen'**
  String uploadFile(String name);

  /// No description provided for @downloadFile.
  ///
  /// In de, this message translates to:
  /// **'{name} herunterladen'**
  String downloadFile(String name);

  /// No description provided for @moreFor.
  ///
  /// In de, this message translates to:
  /// **'Mehr zu {name}'**
  String moreFor(String name);

  /// No description provided for @rename.
  ///
  /// In de, this message translates to:
  /// **'Umbenennen'**
  String get rename;

  /// No description provided for @editText.
  ///
  /// In de, this message translates to:
  /// **'Bearbeiten'**
  String get editText;

  /// No description provided for @emptyFolder.
  ///
  /// In de, this message translates to:
  /// **'Der Ordner ist leer'**
  String get emptyFolder;

  /// No description provided for @tryAgain.
  ///
  /// In de, this message translates to:
  /// **'Noch einmal versuchen'**
  String get tryAgain;

  /// No description provided for @close.
  ///
  /// In de, this message translates to:
  /// **'Schließen'**
  String get close;

  /// No description provided for @dismiss.
  ///
  /// In de, this message translates to:
  /// **'Ausblenden'**
  String get dismiss;

  /// No description provided for @today.
  ///
  /// In de, this message translates to:
  /// **'Heute, {time}'**
  String today(String time);

  /// No description provided for @localFolderFailed.
  ///
  /// In de, this message translates to:
  /// **'Diesen Ordner darf die App nicht lesen'**
  String get localFolderFailed;

  /// No description provided for @nameInvalid.
  ///
  /// In de, this message translates to:
  /// **'Der Name darf keinen Schrägstrich enthalten'**
  String get nameInvalid;

  /// No description provided for @replace.
  ///
  /// In de, this message translates to:
  /// **'Ersetzen'**
  String get replace;

  /// No description provided for @replaceTitle.
  ///
  /// In de, this message translates to:
  /// **'„{name}“ gibt es dort schon'**
  String replaceTitle(String name);

  /// No description provided for @replaceFileBody.
  ///
  /// In de, this message translates to:
  /// **'Die vorhandene Datei wird überschrieben.'**
  String get replaceFileBody;

  /// No description provided for @replaceFolderBody.
  ///
  /// In de, this message translates to:
  /// **'Die Ordner werden zusammengeführt. Dateien mit gleichem Namen werden überschrieben, alle anderen bleiben.'**
  String get replaceFolderBody;

  /// No description provided for @deleteFileTitle.
  ///
  /// In de, this message translates to:
  /// **'„{name}“ löschen?'**
  String deleteFileTitle(String name);

  /// No description provided for @deleteFileBody.
  ///
  /// In de, this message translates to:
  /// **'Das lässt sich auf dem Server nicht rückgängig machen.'**
  String get deleteFileBody;

  /// No description provided for @deleteFolderBody.
  ///
  /// In de, this message translates to:
  /// **'Der Ordner wird mit seinem ganzen Inhalt gelöscht. Das lässt sich auf dem Server nicht rückgängig machen.'**
  String get deleteFolderBody;

  /// No description provided for @transfersWaiting.
  ///
  /// In de, this message translates to:
  /// **'noch {count}'**
  String transfersWaiting(int count);

  /// No description provided for @fileNotFound.
  ///
  /// In de, this message translates to:
  /// **'Das gibt es auf dem Server nicht mehr'**
  String get fileNotFound;

  /// No description provided for @fileDenied.
  ///
  /// In de, this message translates to:
  /// **'Dafür fehlen dir auf dem Server die Rechte'**
  String get fileDenied;

  /// No description provided for @fileExists.
  ///
  /// In de, this message translates to:
  /// **'Unter diesem Namen gibt es schon etwas'**
  String get fileExists;

  /// No description provided for @fileChanged.
  ///
  /// In de, this message translates to:
  /// **'Die Datei wurde inzwischen geändert'**
  String get fileChanged;

  /// No description provided for @fileChangedBody.
  ///
  /// In de, this message translates to:
  /// **'Jemand oder ein Programm auf dem Server hat sie nach dem Öffnen geändert. Überschreiben verwirft diese Änderung.'**
  String get fileChangedBody;

  /// No description provided for @overwrite.
  ///
  /// In de, this message translates to:
  /// **'Überschreiben'**
  String get overwrite;

  /// No description provided for @fileNotText.
  ///
  /// In de, this message translates to:
  /// **'Das ist keine Textdatei, oder sie ist zu groß zum Bearbeiten'**
  String get fileNotText;

  /// No description provided for @fileUnsupported.
  ///
  /// In de, this message translates to:
  /// **'Dieser Server bietet keinen Zugriff auf Dateien an (SFTP)'**
  String get fileUnsupported;

  /// No description provided for @fileLost.
  ///
  /// In de, this message translates to:
  /// **'Keine Verbindung zum Server'**
  String get fileLost;

  /// No description provided for @fileOther.
  ///
  /// In de, this message translates to:
  /// **'Das hat nicht geklappt'**
  String get fileOther;

  /// No description provided for @saved.
  ///
  /// In de, this message translates to:
  /// **'Gesichert'**
  String get saved;

  /// No description provided for @discard.
  ///
  /// In de, this message translates to:
  /// **'Verwerfen'**
  String get discard;

  /// No description provided for @discardTitle.
  ///
  /// In de, this message translates to:
  /// **'Änderungen verwerfen?'**
  String get discardTitle;

  /// No description provided for @discardBody.
  ///
  /// In de, this message translates to:
  /// **'Du hast noch nicht gesichert.'**
  String get discardBody;

  /// No description provided for @mixedLineBreaks.
  ///
  /// In de, this message translates to:
  /// **'Diese Datei hat gemischte Zeilenenden. Beim Sichern werden sie vereinheitlicht.'**
  String get mixedLineBreaks;

  /// No description provided for @failureInterruptedHint.
  ///
  /// In de, this message translates to:
  /// **'Nach falschen Anmeldungen sperren viele Server für kurze Zeit. Warte einen Moment und versuche es dann noch einmal.'**
  String get failureInterruptedHint;

  /// No description provided for @importWithJump.
  ///
  /// In de, this message translates to:
  /// **'über {name}'**
  String importWithJump(String name);

  /// No description provided for @importWithPorts.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Port} other{{count} Ports}}'**
  String importWithPorts(int count);

  /// No description provided for @panePorts.
  ///
  /// In de, this message translates to:
  /// **'Ports'**
  String get panePorts;

  /// No description provided for @portAdd.
  ///
  /// In de, this message translates to:
  /// **'Port weiterleiten'**
  String get portAdd;

  /// No description provided for @portEdit.
  ///
  /// In de, this message translates to:
  /// **'Weiterleitung ändern'**
  String get portEdit;

  /// No description provided for @portsEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Weiterleitung'**
  String get portsEmpty;

  /// No description provided for @portsEmptyHint.
  ///
  /// In de, this message translates to:
  /// **'Öffne eine Webseite oder Datenbank des Servers auf diesem Gerät, als liefe sie hier.'**
  String get portsEmptyHint;

  /// No description provided for @portsBackgroundHint.
  ///
  /// In de, this message translates to:
  /// **'Weiterleitungen laufen nur, solange die App offen ist.'**
  String get portsBackgroundHint;

  /// No description provided for @portDialogHint.
  ///
  /// In de, this message translates to:
  /// **'Der Dienst des Servers ist danach auf diesem Gerät unter 127.0.0.1 erreichbar, und nur hier.'**
  String get portDialogHint;

  /// No description provided for @portRemote.
  ///
  /// In de, this message translates to:
  /// **'Port auf dem Server'**
  String get portRemote;

  /// No description provided for @portLocal.
  ///
  /// In de, this message translates to:
  /// **'Port auf diesem Gerät'**
  String get portLocal;

  /// No description provided for @portHost.
  ///
  /// In de, this message translates to:
  /// **'Adresse, vom Server aus gesehen'**
  String get portHost;

  /// No description provided for @portHostHint.
  ///
  /// In de, this message translates to:
  /// **'„localhost“ ist der Server selbst.'**
  String get portHostHint;

  /// No description provided for @portName.
  ///
  /// In de, this message translates to:
  /// **'Name (freiwillig)'**
  String get portName;

  /// No description provided for @portOpen.
  ///
  /// In de, this message translates to:
  /// **'Offen unter {address}'**
  String portOpen(String address);

  /// No description provided for @portOff.
  ///
  /// In de, this message translates to:
  /// **'Aus'**
  String get portOff;

  /// No description provided for @portWaiting.
  ///
  /// In de, this message translates to:
  /// **'Startet, sobald der Server verbunden ist'**
  String get portWaiting;

  /// No description provided for @portCopy.
  ///
  /// In de, this message translates to:
  /// **'Adresse kopieren'**
  String get portCopy;

  /// No description provided for @portCopied.
  ///
  /// In de, this message translates to:
  /// **'{address} kopiert'**
  String portCopied(String address);

  /// No description provided for @portInUse.
  ///
  /// In de, this message translates to:
  /// **'Port {port} ist auf diesem Gerät schon belegt. Wähle einen anderen.'**
  String portInUse(int port);

  /// No description provided for @portNotAllowed.
  ///
  /// In de, this message translates to:
  /// **'Port {port} ist auf diesem Gerät gesperrt. Nimm einen ab 1024.'**
  String portNotAllowed(int port);

  /// No description provided for @portDenied.
  ///
  /// In de, this message translates to:
  /// **'Der Server erlaubt keine Weiterleitung (AllowTcpForwarding).'**
  String get portDenied;

  /// No description provided for @portNoAnswer.
  ///
  /// In de, this message translates to:
  /// **'Auf {target} hat nichts geantwortet. Läuft der Dienst?'**
  String portNoAnswer(String target);

  /// No description provided for @portOther.
  ///
  /// In de, this message translates to:
  /// **'Die Weiterleitung hat nicht geklappt'**
  String get portOther;

  /// No description provided for @fieldJump.
  ///
  /// In de, this message translates to:
  /// **'Verbinden über'**
  String get fieldJump;

  /// No description provided for @jumpDirect.
  ///
  /// In de, this message translates to:
  /// **'Direkt'**
  String get jumpDirect;

  /// No description provided for @fieldJumpHint.
  ///
  /// In de, this message translates to:
  /// **'Zuerst verbindet sich die App mit diesem Server und von dort aus weiter.'**
  String get fieldJumpHint;

  /// No description provided for @deleteServerJump.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{Ein Server wird} other{{count} Server werden}} bisher über diesen erreicht und danach direkt verbunden.'**
  String deleteServerJump(int count);

  /// No description provided for @failureForwarding.
  ///
  /// In de, this message translates to:
  /// **'Der Sprungserver leitet nicht weiter'**
  String get failureForwarding;

  /// No description provided for @failureForwardingHint.
  ///
  /// In de, this message translates to:
  /// **'Beim Weg zu „{name}“ hat der Sprungserver die Weiterleitung abgelehnt. Dort muss „AllowTcpForwarding yes“ eingestellt sein.'**
  String failureForwardingHint(String name);

  /// No description provided for @failureAtJump.
  ///
  /// In de, this message translates to:
  /// **'Betrifft den Sprungserver „{name}“.'**
  String failureAtJump(String name);

  /// No description provided for @passwordPromptHint.
  ///
  /// In de, this message translates to:
  /// **'Meldest du dich mit einem Schlüssel an? Dann trage ihn unter „Server bearbeiten“ ein.'**
  String get passwordPromptHint;

  /// No description provided for @passphrasePromptHint.
  ///
  /// In de, this message translates to:
  /// **'Dieser Schlüssel ist mit einer eigenen Passphrase geschützt. Das ist nicht das Passwort des Servers.'**
  String get passphrasePromptHint;

  /// No description provided for @failureAuthHint.
  ///
  /// In de, this message translates to:
  /// **'Der Server lässt den Benutzer „{user}“ mit diesem Schlüssel nicht herein. Prüfe, ob der Benutzer stimmt und ob es der richtige Schlüssel ist.'**
  String failureAuthHint(String user);

  /// No description provided for @rememberSecret.
  ///
  /// In de, this message translates to:
  /// **'Merken'**
  String get rememberSecret;

  /// No description provided for @connect.
  ///
  /// In de, this message translates to:
  /// **'Verbinden'**
  String get connect;

  /// No description provided for @show.
  ///
  /// In de, this message translates to:
  /// **'Anzeigen'**
  String get show;

  /// No description provided for @hide.
  ///
  /// In de, this message translates to:
  /// **'Verbergen'**
  String get hide;

  /// No description provided for @open.
  ///
  /// In de, this message translates to:
  /// **'Öffnen'**
  String get open;

  /// No description provided for @save.
  ///
  /// In de, this message translates to:
  /// **'Sichern'**
  String get save;

  /// No description provided for @edit.
  ///
  /// In de, this message translates to:
  /// **'Bearbeiten'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In de, this message translates to:
  /// **'Löschen'**
  String get delete;

  /// No description provided for @add.
  ///
  /// In de, this message translates to:
  /// **'Hinzufügen'**
  String get add;

  /// No description provided for @more.
  ///
  /// In de, this message translates to:
  /// **'Mehr'**
  String get more;

  /// No description provided for @newServer.
  ///
  /// In de, this message translates to:
  /// **'Neuer Server'**
  String get newServer;

  /// No description provided for @editServer.
  ///
  /// In de, this message translates to:
  /// **'Server bearbeiten'**
  String get editServer;

  /// No description provided for @fieldIcon.
  ///
  /// In de, this message translates to:
  /// **'Symbol'**
  String get fieldIcon;

  /// No description provided for @fieldName.
  ///
  /// In de, this message translates to:
  /// **'Name'**
  String get fieldName;

  /// No description provided for @fieldNameHint.
  ///
  /// In de, this message translates to:
  /// **'Leer lassen, dann steht hier die Adresse'**
  String get fieldNameHint;

  /// No description provided for @fieldGroup.
  ///
  /// In de, this message translates to:
  /// **'Gruppe'**
  String get fieldGroup;

  /// No description provided for @fieldHost.
  ///
  /// In de, this message translates to:
  /// **'Adresse'**
  String get fieldHost;

  /// No description provided for @fieldPort.
  ///
  /// In de, this message translates to:
  /// **'Port'**
  String get fieldPort;

  /// No description provided for @fieldUser.
  ///
  /// In de, this message translates to:
  /// **'Benutzer'**
  String get fieldUser;

  /// No description provided for @fieldRequired.
  ///
  /// In de, this message translates to:
  /// **'Fehlt noch'**
  String get fieldRequired;

  /// No description provided for @fieldHostInvalid.
  ///
  /// In de, this message translates to:
  /// **'Ohne Leerzeichen, nur die Adresse'**
  String get fieldHostInvalid;

  /// No description provided for @fieldPortInvalid.
  ///
  /// In de, this message translates to:
  /// **'1 bis 65535'**
  String get fieldPortInvalid;

  /// No description provided for @loginPassword.
  ///
  /// In de, this message translates to:
  /// **'Passwort'**
  String get loginPassword;

  /// No description provided for @loginKey.
  ///
  /// In de, this message translates to:
  /// **'Schlüssel'**
  String get loginKey;

  /// No description provided for @passwordOptional.
  ///
  /// In de, this message translates to:
  /// **'Leer lassen, dann fragt die App beim Verbinden'**
  String get passwordOptional;

  /// No description provided for @passwordKept.
  ///
  /// In de, this message translates to:
  /// **'Gespeichert. Leer lassen, um es zu behalten'**
  String get passwordKept;

  /// No description provided for @keyChoose.
  ///
  /// In de, this message translates to:
  /// **'Schlüssel wählen'**
  String get keyChoose;

  /// No description provided for @keyNone.
  ///
  /// In de, this message translates to:
  /// **'Noch kein Schlüssel gespeichert'**
  String get keyNone;

  /// No description provided for @tmuxTitle.
  ///
  /// In de, this message translates to:
  /// **'Mit tmux weiterlaufen'**
  String get tmuxTitle;

  /// No description provided for @tmuxHint.
  ///
  /// In de, this message translates to:
  /// **'Reißt die Verbindung ab, läuft deine Sitzung auf dem Server weiter. Dafür muss dort tmux installiert sein.'**
  String get tmuxHint;

  /// No description provided for @forgetHostKey.
  ///
  /// In de, this message translates to:
  /// **'Fingerabdruck vergessen'**
  String get forgetHostKey;

  /// No description provided for @forgetHostKeyBody.
  ///
  /// In de, this message translates to:
  /// **'Beim nächsten Verbinden zeigt die App den neuen Fingerabdruck und fragt dich. Mach das nur, wenn du weißt, warum er sich geändert hat.'**
  String get forgetHostKeyBody;

  /// No description provided for @forget.
  ///
  /// In de, this message translates to:
  /// **'Vergessen'**
  String get forget;

  /// No description provided for @forgotHostKey.
  ///
  /// In de, this message translates to:
  /// **'Fingerabdruck vergessen'**
  String get forgotHostKey;

  /// No description provided for @deleteServerTitle.
  ///
  /// In de, this message translates to:
  /// **'{name} löschen?'**
  String deleteServerTitle(String name);

  /// No description provided for @deleteServerBody.
  ///
  /// In de, this message translates to:
  /// **'Der Eintrag und seine Anmeldung werden aus der App gelöscht. Auf dem Server selbst ändert sich nichts.'**
  String get deleteServerBody;

  /// No description provided for @keysTitle.
  ///
  /// In de, this message translates to:
  /// **'Schlüssel'**
  String get keysTitle;

  /// No description provided for @keysHint.
  ///
  /// In de, this message translates to:
  /// **'Private SSH-Schlüssel, verschlüsselt auf diesem Gerät'**
  String get keysHint;

  /// No description provided for @keyAdd.
  ///
  /// In de, this message translates to:
  /// **'Schlüssel hinzufügen'**
  String get keyAdd;

  /// No description provided for @keyCreate.
  ///
  /// In de, this message translates to:
  /// **'Neuen Schlüssel erstellen'**
  String get keyCreate;

  /// No description provided for @keyCreatePrivate.
  ///
  /// In de, this message translates to:
  /// **'Bleibt hier: verschlüsselt in dieser App auf diesem Gerät. Du gibst ihn nie weiter.'**
  String get keyCreatePrivate;

  /// No description provided for @keyCreatePublic.
  ///
  /// In de, this message translates to:
  /// **'Kommt auf den Server. Er ist nicht geheim. Nach dem Erstellen kannst du ihn kopieren.'**
  String get keyCreatePublic;

  /// No description provided for @keyCreated.
  ///
  /// In de, this message translates to:
  /// **'Schlüssel ist fertig'**
  String get keyCreated;

  /// No description provided for @publicKey.
  ///
  /// In de, this message translates to:
  /// **'Öffentlicher Schlüssel'**
  String get publicKey;

  /// No description provided for @publicKeyHint.
  ///
  /// In de, this message translates to:
  /// **'Der Server muss diesen Schlüssel kennen, sonst lehnt er dich ab. Verbinde dich wie bisher, füge den Befehl im Terminal ein und drücke Enter. Er ergänzt die Datei ~/.ssh/authorized_keys.'**
  String get publicKeyHint;

  /// No description provided for @publicKeyCopyCommand.
  ///
  /// In de, this message translates to:
  /// **'Befehl für den Server kopieren'**
  String get publicKeyCopyCommand;

  /// No description provided for @publicKeyCopy.
  ///
  /// In de, this message translates to:
  /// **'Nur den Schlüssel kopieren'**
  String get publicKeyCopy;

  /// No description provided for @create.
  ///
  /// In de, this message translates to:
  /// **'Erstellen'**
  String get create;

  /// No description provided for @done.
  ///
  /// In de, this message translates to:
  /// **'Fertig'**
  String get done;

  /// No description provided for @keyFromFile.
  ///
  /// In de, this message translates to:
  /// **'Aus Datei laden'**
  String get keyFromFile;

  /// No description provided for @keyPath.
  ///
  /// In de, this message translates to:
  /// **'Oder Pfad eingeben'**
  String get keyPath;

  /// No description provided for @keyPathNotFound.
  ///
  /// In de, this message translates to:
  /// **'Diese Datei gibt es nicht'**
  String get keyPathNotFound;

  /// No description provided for @keyPathLoad.
  ///
  /// In de, this message translates to:
  /// **'Laden'**
  String get keyPathLoad;

  /// No description provided for @keyPem.
  ///
  /// In de, this message translates to:
  /// **'Privater Schlüssel'**
  String get keyPem;

  /// No description provided for @keyPemHint.
  ///
  /// In de, this message translates to:
  /// **'Beginnt mit -----BEGIN'**
  String get keyPemHint;

  /// No description provided for @keyInvalid.
  ///
  /// In de, this message translates to:
  /// **'Das ist kein unterstützter privater Schlüssel'**
  String get keyInvalid;

  /// No description provided for @keyLocked.
  ///
  /// In de, this message translates to:
  /// **'Mit Passphrase geschützt'**
  String get keyLocked;

  /// No description provided for @keyPassphraseHint.
  ///
  /// In de, this message translates to:
  /// **'Leer lassen, dann fragt die App beim Verbinden'**
  String get keyPassphraseHint;

  /// No description provided for @keyUsedBy.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =0{Nicht benutzt} =1{Von 1 Server benutzt} other{Von {count} Servern benutzt}}'**
  String keyUsedBy(int count);

  /// No description provided for @deleteKeyTitle.
  ///
  /// In de, this message translates to:
  /// **'{name} löschen?'**
  String deleteKeyTitle(String name);

  /// No description provided for @deleteKeyBody.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =0{Kein Server benutzt diesen Schlüssel.} =1{1 Server benutzt diesen Schlüssel und fragt danach nach einem Passwort.} other{{count} Server benutzen diesen Schlüssel und fragen danach nach einem Passwort.}} Das lässt sich nicht rückgängig machen.'**
  String deleteKeyBody(int count);

  /// No description provided for @dataSection.
  ///
  /// In de, this message translates to:
  /// **'Daten'**
  String get dataSection;

  /// No description provided for @importTitle.
  ///
  /// In de, this message translates to:
  /// **'Importieren'**
  String get importTitle;

  /// No description provided for @importHint.
  ///
  /// In de, this message translates to:
  /// **'Server aus anderen Programmen übernehmen'**
  String get importHint;

  /// No description provided for @importTermiusHint.
  ///
  /// In de, this message translates to:
  /// **'Server, Passwörter und Schlüssel'**
  String get importTermiusHint;

  /// No description provided for @importTermiusFilesHint.
  ///
  /// In de, this message translates to:
  /// **'export.json und Schlüssel zusammen auswählen'**
  String get importTermiusFilesHint;

  /// No description provided for @importTermiusHelp.
  ///
  /// In de, this message translates to:
  /// **'Termius hat keinen eigenen Export. Das freie Programm termius-export liest deine Daten auf diesem Mac aus und schickt nichts ins Internet. Zum Starten brauchst du uv.'**
  String get importTermiusHelp;

  /// No description provided for @importTermiusStep1.
  ///
  /// In de, this message translates to:
  /// **'Beende Termius. Kopiere den Befehl und führe ihn im Terminal aus.'**
  String get importTermiusStep1;

  /// No description provided for @importTermiusStep2.
  ///
  /// In de, this message translates to:
  /// **'Der Mac fragt nach dem Schlüsselbund. Gib dein Mac-Passwort ein und klicke auf „Erlauben“.'**
  String get importTermiusStep2;

  /// No description provided for @importTermiusStep3.
  ///
  /// In de, this message translates to:
  /// **'Wähle hier den neuen Ordner termius-export aus.'**
  String get importTermiusStep3;

  /// No description provided for @importTermiusWarning.
  ///
  /// In de, this message translates to:
  /// **'In dem Ordner stehen deine Passwörter und Schlüssel offen lesbar. Lösche ihn gleich nach dem Import.'**
  String get importTermiusWarning;

  /// No description provided for @copyCommand.
  ///
  /// In de, this message translates to:
  /// **'Befehl kopieren'**
  String get copyCommand;

  /// No description provided for @chooseFolder.
  ///
  /// In de, this message translates to:
  /// **'Ordner wählen'**
  String get chooseFolder;

  /// No description provided for @importLoginAdded.
  ///
  /// In de, this message translates to:
  /// **'Fehlendes wird ergänzt'**
  String get importLoginAdded;

  /// No description provided for @importLoginReplaced.
  ///
  /// In de, this message translates to:
  /// **'Anmeldung wird ersetzt'**
  String get importLoginReplaced;

  /// No description provided for @importLooseKeys.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 weiterer Schlüssel} other{{count} weitere Schlüssel}}'**
  String importLooseKeys(int count);

  /// No description provided for @importConfirmKeys.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Schlüssel übernehmen} other{{count} Schlüssel übernehmen}}'**
  String importConfirmKeys(int count);

  /// No description provided for @importDoneKeys.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Schlüssel übernommen} other{{count} Schlüssel übernommen}}'**
  String importDoneKeys(int count);

  /// No description provided for @importTabbyHint.
  ///
  /// In de, this message translates to:
  /// **'Datei config.yaml'**
  String get importTabbyHint;

  /// No description provided for @importSshFolderHint.
  ///
  /// In de, this message translates to:
  /// **'Im Ordner .ssh einfach auf „Öffnen“ klicken'**
  String get importSshFolderHint;

  /// No description provided for @importSshFilesHint.
  ///
  /// In de, this message translates to:
  /// **'config, Schlüssel und known_hosts zusammen auswählen'**
  String get importSshFilesHint;

  /// No description provided for @importOther.
  ///
  /// In de, this message translates to:
  /// **'Andere Datei'**
  String get importOther;

  /// No description provided for @importOtherHint.
  ///
  /// In de, this message translates to:
  /// **'Wird automatisch erkannt'**
  String get importOtherHint;

  /// No description provided for @importFailed.
  ///
  /// In de, this message translates to:
  /// **'Darin wurden keine Server gefunden. Prüfe, ob es die richtige Datei ist.'**
  String get importFailed;

  /// No description provided for @importOpenVault.
  ///
  /// In de, this message translates to:
  /// **'Tabby-Tresor öffnen'**
  String get importOpenVault;

  /// No description provided for @importOpenVaultHint.
  ///
  /// In de, this message translates to:
  /// **'Übernimmt auch die Passwörter'**
  String get importOpenVaultHint;

  /// No description provided for @importVaultPassword.
  ///
  /// In de, this message translates to:
  /// **'Tresor-Passwort aus Tabby'**
  String get importVaultPassword;

  /// No description provided for @importAllLocked.
  ///
  /// In de, this message translates to:
  /// **'Diese Datei ist ganz verschlüsselt. Öffne zuerst den Tresor.'**
  String get importAllLocked;

  /// No description provided for @importNothing.
  ///
  /// In de, this message translates to:
  /// **'Keine Server gefunden'**
  String get importNothing;

  /// No description provided for @importAddKeys.
  ///
  /// In de, this message translates to:
  /// **'Schlüsseldateien hinzufügen'**
  String get importAddKeys;

  /// No description provided for @importAddKeysHint.
  ///
  /// In de, this message translates to:
  /// **'Es fehlen: {names}'**
  String importAddKeysHint(String names);

  /// No description provided for @importWithKey.
  ///
  /// In de, this message translates to:
  /// **'Schlüssel {name}'**
  String importWithKey(String name);

  /// No description provided for @importWithPassword.
  ///
  /// In de, this message translates to:
  /// **'mit Passwort'**
  String get importWithPassword;

  /// No description provided for @importKeyMissing.
  ///
  /// In de, this message translates to:
  /// **'Schlüssel {name} fehlt'**
  String importKeyMissing(String name);

  /// No description provided for @importExists.
  ///
  /// In de, this message translates to:
  /// **'schon vorhanden'**
  String get importExists;

  /// No description provided for @importNotes.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Hinweis} other{{count} Hinweise}}'**
  String importNotes(int count);

  /// No description provided for @importConfirm.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Server übernehmen} other{{count} Server übernehmen}}'**
  String importConfirm(int count);

  /// No description provided for @importDone.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Server übernommen} other{{count} Server übernommen}}'**
  String importDone(int count);

  /// No description provided for @noteJumpHost.
  ///
  /// In de, this message translates to:
  /// **'Sprungserver nicht gefunden oder mehrere hintereinander'**
  String get noteJumpHost;

  /// No description provided for @notePortForwarding.
  ///
  /// In de, this message translates to:
  /// **'Nur Weiterleitungen vom Server auf dieses Gerät werden übernommen'**
  String get notePortForwarding;

  /// No description provided for @noteProxy.
  ///
  /// In de, this message translates to:
  /// **'Proxy wird nicht unterstützt'**
  String get noteProxy;

  /// No description provided for @noteNoHost.
  ///
  /// In de, this message translates to:
  /// **'Übersprungen, weil die Adresse fehlt'**
  String get noteNoHost;

  /// No description provided for @noteNotSsh.
  ///
  /// In de, this message translates to:
  /// **'Übersprungen, weil es keine SSH-Verbindung ist'**
  String get noteNotSsh;

  /// No description provided for @noteInclude.
  ///
  /// In de, this message translates to:
  /// **'Eingebundene Datei liegt außerhalb der Auswahl'**
  String get noteInclude;

  /// No description provided for @noteMatch.
  ///
  /// In de, this message translates to:
  /// **'Match-Block wird nicht ausgewertet'**
  String get noteMatch;

  /// No description provided for @noteKeyUnusable.
  ///
  /// In de, this message translates to:
  /// **'Schlüssel hat ein fremdes Format'**
  String get noteKeyUnusable;

  /// No description provided for @importCsv.
  ///
  /// In de, this message translates to:
  /// **'Tabelle (CSV)'**
  String get importCsv;

  /// No description provided for @importCsvHint.
  ///
  /// In de, this message translates to:
  /// **'Eine Zeile je Server, zum Beispiel aus Excel'**
  String get importCsvHint;

  /// No description provided for @importMore.
  ///
  /// In de, this message translates to:
  /// **'Weitere Programme'**
  String get importMore;

  /// No description provided for @importExperimental.
  ///
  /// In de, this message translates to:
  /// **'experimentell'**
  String get importExperimental;

  /// No description provided for @importMoreHint.
  ///
  /// In de, this message translates to:
  /// **'Mit nachgebauten Beispielen getestet, nicht mit echten Dateien aus jedem Programm. Sieh dir die Vorschau deshalb genau an.'**
  String get importMoreHint;

  /// No description provided for @importElectermHint.
  ///
  /// In de, this message translates to:
  /// **'Lesezeichen als .json exportieren'**
  String get importElectermHint;

  /// No description provided for @importFileZillaHint.
  ///
  /// In de, this message translates to:
  /// **'Datei → Exportieren, nur SFTP-Server'**
  String get importFileZillaHint;

  /// No description provided for @importITermHint.
  ///
  /// In de, this message translates to:
  /// **'Profile als JSON sichern, die ssh starten'**
  String get importITermHint;

  /// No description provided for @importMobaHint.
  ///
  /// In de, this message translates to:
  /// **'Sitzungen als .mxtsessions exportieren'**
  String get importMobaHint;

  /// No description provided for @importMRemoteHint.
  ///
  /// In de, this message translates to:
  /// **'Datei confCons.xml'**
  String get importMRemoteHint;

  /// No description provided for @importPuttyHint.
  ///
  /// In de, this message translates to:
  /// **'In regedit HKEY_CURRENT_USER\\Software\\SimonTatham exportieren. Schlüssel (.ppk) gleich mit auswählen'**
  String get importPuttyHint;

  /// No description provided for @importRemminaHint.
  ///
  /// In de, this message translates to:
  /// **'Dateien aus ~/.local/share/remmina'**
  String get importRemminaHint;

  /// No description provided for @importCrtHint.
  ///
  /// In de, this message translates to:
  /// **'Tools → Export Settings, als .xml'**
  String get importCrtHint;

  /// No description provided for @importWindowsTerminalHint.
  ///
  /// In de, this message translates to:
  /// **'settings.json mit Profilen, die ssh starten'**
  String get importWindowsTerminalHint;

  /// No description provided for @importWinScpHint.
  ///
  /// In de, this message translates to:
  /// **'Konfiguration exportieren (WinSCP.ini)'**
  String get importWinScpHint;

  /// No description provided for @importXshellHint.
  ///
  /// In de, this message translates to:
  /// **'Datei → Exportieren (.xts) oder einzelne .xsh'**
  String get importXshellHint;

  /// No description provided for @notePasswordLocked.
  ///
  /// In de, this message translates to:
  /// **'Passwort ist verschlüsselt. Die App fragt beim ersten Verbinden danach'**
  String get notePasswordLocked;

  /// No description provided for @noteFileEncrypted.
  ///
  /// In de, this message translates to:
  /// **'Die Datei ist ganz verschlüsselt. Sichere sie im Programm einmal ohne Verschlüsselung'**
  String get noteFileEncrypted;

  /// No description provided for @csvColumns.
  ///
  /// In de, this message translates to:
  /// **'Spalten zuordnen'**
  String get csvColumns;

  /// No description provided for @csvColumnsHint.
  ///
  /// In de, this message translates to:
  /// **'Falls etwas falsch erkannt wurde'**
  String get csvColumnsHint;

  /// No description provided for @csvHostMissing.
  ///
  /// In de, this message translates to:
  /// **'Wähle, in welcher Spalte die Adresse steht'**
  String get csvHostMissing;

  /// No description provided for @csvNoColumn.
  ///
  /// In de, this message translates to:
  /// **'Nicht vorhanden'**
  String get csvNoColumn;

  /// No description provided for @csvColumn.
  ///
  /// In de, this message translates to:
  /// **'Spalte {number}'**
  String csvColumn(int number);

  /// No description provided for @csvHost.
  ///
  /// In de, this message translates to:
  /// **'Adresse'**
  String get csvHost;

  /// No description provided for @csvName.
  ///
  /// In de, this message translates to:
  /// **'Name'**
  String get csvName;

  /// No description provided for @csvPort.
  ///
  /// In de, this message translates to:
  /// **'Port'**
  String get csvPort;

  /// No description provided for @csvUser.
  ///
  /// In de, this message translates to:
  /// **'Benutzer'**
  String get csvUser;

  /// No description provided for @csvPassword.
  ///
  /// In de, this message translates to:
  /// **'Passwort'**
  String get csvPassword;

  /// No description provided for @csvGroup.
  ///
  /// In de, this message translates to:
  /// **'Gruppe'**
  String get csvGroup;

  /// No description provided for @syncTitle.
  ///
  /// In de, this message translates to:
  /// **'Abgleich und Sicherung'**
  String get syncTitle;

  /// No description provided for @syncHint.
  ///
  /// In de, this message translates to:
  /// **'Gleicher Stand auf allen Geräten'**
  String get syncHint;

  /// No description provided for @syncNeedsYou.
  ///
  /// In de, this message translates to:
  /// **'Ein Speicherort braucht dich'**
  String get syncNeedsYou;

  /// No description provided for @syncIntro.
  ///
  /// In de, this message translates to:
  /// **'Mit dem Abgleich siehst du deine Server, Schlüssel und Befehle auf allen Geräten. Alles wird vorher auf diesem Gerät verschlüsselt. Dafür brauchst du ein Hauptpasswort.'**
  String get syncIntro;

  /// No description provided for @syncSetPassword.
  ///
  /// In de, this message translates to:
  /// **'Hauptpasswort festlegen'**
  String get syncSetPassword;

  /// No description provided for @syncChangePassword.
  ///
  /// In de, this message translates to:
  /// **'Hauptpasswort ändern'**
  String get syncChangePassword;

  /// No description provided for @syncPassword.
  ///
  /// In de, this message translates to:
  /// **'Hauptpasswort'**
  String get syncPassword;

  /// No description provided for @syncPasswordRepeat.
  ///
  /// In de, this message translates to:
  /// **'Hauptpasswort wiederholen'**
  String get syncPasswordRepeat;

  /// No description provided for @syncPasswordOld.
  ///
  /// In de, this message translates to:
  /// **'Bisheriges Hauptpasswort'**
  String get syncPasswordOld;

  /// No description provided for @syncPasswordAdvice.
  ///
  /// In de, this message translates to:
  /// **'Am besten sechs zufällige Wörter. Niemand kann es zurücksetzen, schreib es deshalb auf Papier.'**
  String get syncPasswordAdvice;

  /// No description provided for @syncPasswordWeak.
  ///
  /// In de, this message translates to:
  /// **'Noch zu leicht zu erraten'**
  String get syncPasswordWeak;

  /// No description provided for @syncPasswordGood.
  ///
  /// In de, this message translates to:
  /// **'Gut'**
  String get syncPasswordGood;

  /// No description provided for @syncPasswordStrong.
  ///
  /// In de, this message translates to:
  /// **'Stark'**
  String get syncPasswordStrong;

  /// No description provided for @syncPasswordDifferent.
  ///
  /// In de, this message translates to:
  /// **'Die beiden Eingaben sind verschieden'**
  String get syncPasswordDifferent;

  /// No description provided for @syncPasswordChanged.
  ///
  /// In de, this message translates to:
  /// **'Hauptpasswort geändert. Deine anderen Geräte fragen beim nächsten Abgleich danach. Speichere auch eine neue Sicherung.'**
  String get syncPasswordChanged;

  /// No description provided for @syncAllDone.
  ///
  /// In de, this message translates to:
  /// **'Alles aktuell'**
  String get syncAllDone;

  /// No description provided for @syncRunning.
  ///
  /// In de, this message translates to:
  /// **'Wird abgeglichen'**
  String get syncRunning;

  /// No description provided for @syncNoPlaces.
  ///
  /// In de, this message translates to:
  /// **'Noch kein Speicherort'**
  String get syncNoPlaces;

  /// No description provided for @syncNoPlacesHint.
  ///
  /// In de, this message translates to:
  /// **'Deine Daten liegen nur auf diesem Gerät'**
  String get syncNoPlacesHint;

  /// No description provided for @syncWaiting.
  ///
  /// In de, this message translates to:
  /// **'Wartet auf den Abgleich'**
  String get syncWaiting;

  /// No description provided for @syncNow.
  ///
  /// In de, this message translates to:
  /// **'Jetzt abgleichen'**
  String get syncNow;

  /// No description provided for @syncLastAt.
  ///
  /// In de, this message translates to:
  /// **'Zuletzt um {time}'**
  String syncLastAt(String time);

  /// No description provided for @syncAddPlace.
  ///
  /// In de, this message translates to:
  /// **'Speicherort hinzufügen'**
  String get syncAddPlace;

  /// No description provided for @syncAddPlaceHint.
  ///
  /// In de, this message translates to:
  /// **'Dort liegt nur eine verschlüsselte Datei. Mit zwei Orten bist du auch sicher, wenn einer ausfällt.'**
  String get syncAddPlaceHint;

  /// No description provided for @syncNewPlace.
  ///
  /// In de, this message translates to:
  /// **'Neuer Server oder Storage Box'**
  String get syncNewPlace;

  /// No description provided for @syncNewPlaceHint.
  ///
  /// In de, this message translates to:
  /// **'Zuerst als Server anlegen, dann hier auswählen'**
  String get syncNewPlaceHint;

  /// No description provided for @syncRemovePlace.
  ///
  /// In de, this message translates to:
  /// **'Hier nicht mehr abgleichen'**
  String get syncRemovePlace;

  /// No description provided for @syncRemovePlaceHint.
  ///
  /// In de, this message translates to:
  /// **'Das gilt für alle deine Geräte. Die verschlüsselte Datei auf dem Server bleibt liegen.'**
  String get syncRemovePlaceHint;

  /// No description provided for @syncUnreachable.
  ///
  /// In de, this message translates to:
  /// **'Nicht erreichbar'**
  String get syncUnreachable;

  /// No description provided for @syncAuthFailed.
  ///
  /// In de, this message translates to:
  /// **'Anmeldung abgelehnt'**
  String get syncAuthFailed;

  /// No description provided for @syncNoLogin.
  ///
  /// In de, this message translates to:
  /// **'Anmeldung fehlt'**
  String get syncNoLogin;

  /// No description provided for @syncHostKeyUnknown.
  ///
  /// In de, this message translates to:
  /// **'Fingerabdruck bestätigen'**
  String get syncHostKeyUnknown;

  /// No description provided for @syncHostKeyChanged.
  ///
  /// In de, this message translates to:
  /// **'Fingerabdruck hat sich geändert'**
  String get syncHostKeyChanged;

  /// No description provided for @syncHostKeyChangedHint.
  ///
  /// In de, this message translates to:
  /// **'Der Server weist sich anders aus als bisher. Verbinde dich einmal im Terminal, dort siehst du, was sich geändert hat.'**
  String get syncHostKeyChangedHint;

  /// No description provided for @syncNoFiles.
  ///
  /// In de, this message translates to:
  /// **'Kein Zugriff auf Dateien'**
  String get syncNoFiles;

  /// No description provided for @syncPasswordNeeded.
  ///
  /// In de, this message translates to:
  /// **'Anderes Hauptpasswort'**
  String get syncPasswordNeeded;

  /// No description provided for @syncPasswordNeededHint.
  ///
  /// In de, this message translates to:
  /// **'Gib das Hauptpasswort ein, das an diesem Speicherort gilt. Danach gilt es auch auf diesem Gerät.'**
  String get syncPasswordNeededHint;

  /// No description provided for @syncNewerApp.
  ///
  /// In de, this message translates to:
  /// **'Aktualisiere Bitsky auf diesem Gerät'**
  String get syncNewerApp;

  /// No description provided for @syncDamaged.
  ///
  /// In de, this message translates to:
  /// **'Datei ist beschädigt'**
  String get syncDamaged;

  /// No description provided for @syncDamagedHint.
  ///
  /// In de, this message translates to:
  /// **'Die Datei ~/.bitsky/vault.bin lässt sich nicht öffnen und bleibt deshalb unberührt. Benenne sie auf dem Server um, dann legt die App beim nächsten Abgleich eine neue an.'**
  String get syncDamagedHint;

  /// No description provided for @syncFailed.
  ///
  /// In de, this message translates to:
  /// **'Hat nicht geklappt'**
  String get syncFailed;

  /// No description provided for @backupSection.
  ///
  /// In de, this message translates to:
  /// **'Sicherungsdatei'**
  String get backupSection;

  /// No description provided for @backupSave.
  ///
  /// In de, this message translates to:
  /// **'Sicherung speichern'**
  String get backupSave;

  /// No description provided for @backupNever.
  ///
  /// In de, this message translates to:
  /// **'Für den Notfall und für ein neues Gerät'**
  String get backupNever;

  /// No description provided for @backupLast.
  ///
  /// In de, this message translates to:
  /// **'Zuletzt am {date}'**
  String backupLast(String date);

  /// No description provided for @backupSaved.
  ///
  /// In de, this message translates to:
  /// **'Gespeichert. Schick dir die Datei zum Beispiel per Mail. Ohne Hauptpasswort kann sie niemand lesen.'**
  String get backupSaved;

  /// No description provided for @backupOpen.
  ///
  /// In de, this message translates to:
  /// **'Sicherung öffnen'**
  String get backupOpen;

  /// No description provided for @backupOpenHint.
  ///
  /// In de, this message translates to:
  /// **'Fehlendes kommt dazu, Neueres bleibt'**
  String get backupOpenHint;

  /// No description provided for @backupPassword.
  ///
  /// In de, this message translates to:
  /// **'Hauptpasswort der Sicherung'**
  String get backupPassword;

  /// No description provided for @backupWrong.
  ///
  /// In de, this message translates to:
  /// **'Das Hauptpasswort stimmt nicht, oder die Datei ist beschädigt'**
  String get backupWrong;

  /// No description provided for @backupInvalid.
  ///
  /// In de, this message translates to:
  /// **'Das ist keine Sicherung von Bitsky'**
  String get backupInvalid;

  /// No description provided for @backupDone.
  ///
  /// In de, this message translates to:
  /// **'Sicherung übernommen'**
  String get backupDone;

  /// No description provided for @lockSection.
  ///
  /// In de, this message translates to:
  /// **'Sicherheit'**
  String get lockSection;

  /// No description provided for @lockTitle.
  ///
  /// In de, this message translates to:
  /// **'App-Sperre'**
  String get lockTitle;

  /// No description provided for @lockHint.
  ///
  /// In de, this message translates to:
  /// **'Bitsky öffnet sich nur mit Gesicht, Fingerabdruck oder dem Code des Geräts. Verbindungen laufen weiter.'**
  String get lockHint;

  /// No description provided for @lockWhen.
  ///
  /// In de, this message translates to:
  /// **'Sperren'**
  String get lockWhen;

  /// No description provided for @lockImmediately.
  ///
  /// In de, this message translates to:
  /// **'Sofort beim Verlassen'**
  String get lockImmediately;

  /// No description provided for @lockMinute.
  ///
  /// In de, this message translates to:
  /// **'Nach 1 Minute'**
  String get lockMinute;

  /// No description provided for @lockFiveMinutes.
  ///
  /// In de, this message translates to:
  /// **'Nach 5 Minuten'**
  String get lockFiveMinutes;

  /// No description provided for @lockStart.
  ///
  /// In de, this message translates to:
  /// **'Nur beim Start der App'**
  String get lockStart;

  /// No description provided for @lockNoDeviceCode.
  ///
  /// In de, this message translates to:
  /// **'Richte zuerst in den Einstellungen deines Geräts einen Code ein'**
  String get lockNoDeviceCode;

  /// No description provided for @lockReason.
  ///
  /// In de, this message translates to:
  /// **'Bestätige, dass du es bist'**
  String get lockReason;

  /// No description provided for @lockReasonMac.
  ///
  /// In de, this message translates to:
  /// **'deine Server anzuzeigen'**
  String get lockReasonMac;

  /// No description provided for @lockScreenTitle.
  ///
  /// In de, this message translates to:
  /// **'Bitsky ist gesperrt'**
  String get lockScreenTitle;

  /// No description provided for @unlock.
  ///
  /// In de, this message translates to:
  /// **'Entsperren'**
  String get unlock;

  /// No description provided for @noteUserGuessed.
  ///
  /// In de, this message translates to:
  /// **'Kein Benutzer angegeben, deshalb eingetragen'**
  String get noteUserGuessed;

  /// No description provided for @vaultBrokenTitle.
  ///
  /// In de, this message translates to:
  /// **'Deine Daten lassen sich nicht öffnen'**
  String get vaultBrokenTitle;

  /// No description provided for @vaultBrokenBody.
  ///
  /// In de, this message translates to:
  /// **'Der Schlüssel dazu fehlt, oder die Datei ist beschädigt. Hast du gerade den Zugriff auf den Schlüsselbund abgelehnt, dann versuche es noch einmal.'**
  String get vaultBrokenBody;

  /// No description provided for @retry.
  ///
  /// In de, this message translates to:
  /// **'Noch einmal versuchen'**
  String get retry;

  /// No description provided for @startOver.
  ///
  /// In de, this message translates to:
  /// **'Neu anfangen'**
  String get startOver;

  /// No description provided for @startOverBody.
  ///
  /// In de, this message translates to:
  /// **'Die App beginnt leer. Die alte Datei bleibt auf dem Gerät liegen, wird aber nicht mehr benutzt.'**
  String get startOverBody;

  /// No description provided for @aboutSection.
  ///
  /// In de, this message translates to:
  /// **'Über Bitsky'**
  String get aboutSection;

  /// No description provided for @aboutVersion.
  ///
  /// In de, this message translates to:
  /// **'Version {version}'**
  String aboutVersion(String version);

  /// No description provided for @aboutPrivacy.
  ///
  /// In de, this message translates to:
  /// **'Datenschutz'**
  String get aboutPrivacy;

  /// No description provided for @aboutPrivacyHint.
  ///
  /// In de, this message translates to:
  /// **'Bitsky sammelt keine Daten'**
  String get aboutPrivacyHint;

  /// No description provided for @aboutSource.
  ///
  /// In de, this message translates to:
  /// **'Quellcode'**
  String get aboutSource;

  /// No description provided for @aboutSourceHint.
  ///
  /// In de, this message translates to:
  /// **'Bitsky ist frei und quelloffen'**
  String get aboutSourceHint;

  /// No description provided for @aboutLicenses.
  ///
  /// In de, this message translates to:
  /// **'Lizenzen'**
  String get aboutLicenses;

  /// No description provided for @aboutLicensesHint.
  ///
  /// In de, this message translates to:
  /// **'Die freien Bausteine, aus denen Bitsky besteht'**
  String get aboutLicensesHint;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
