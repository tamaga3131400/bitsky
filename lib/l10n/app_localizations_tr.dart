// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get navServers => 'Sunucular';

  @override
  String get navTerminal => 'Terminal';

  @override
  String get navCommands => 'Komutlar';

  @override
  String get navSettings => 'Ayarlar';

  @override
  String get search => 'Ara';

  @override
  String get addServer => 'Sunucu ekle';

  @override
  String get noServers => 'Henüz sunucu yok';

  @override
  String get noMatches => 'Bir şey bulunamadı';

  @override
  String openTabs(int count) {
    return '$count sekme';
  }

  @override
  String get noSessions => 'Açık bağlantı yok';

  @override
  String get noSessionsHint => 'Bağlanmak için bir sunucu seçin.';

  @override
  String connecting(String name) {
    return '$name sunucusuna bağlanılıyor …';
  }

  @override
  String get disconnected => 'Bağlantı kapandı';

  @override
  String get reconnect => 'Yeniden bağlan';

  @override
  String get newTab => 'Yeni sekme';

  @override
  String get closeTab => 'Sekmeyi kapat';

  @override
  String get commandSearch => 'Komut ara';

  @override
  String get clearSearch => 'Aramayı temizle';

  @override
  String get allCommands => 'Hepsi';

  @override
  String get ownCommands => 'Benimkiler';

  @override
  String get commandAdd => 'Kendi komutum';

  @override
  String get commandEdit => 'Komutu değiştir';

  @override
  String get commandText => 'Komut';

  @override
  String commandTextHint(String example) {
    return '$example yazarsanız, uygulama komutu yapıştırmadan önce o kısmı size sorar. Birkaç komutu && ile birbirine bağlayabilirsiniz.';
  }

  @override
  String get commandHint => 'İzah (mecburî değil)';

  @override
  String get commandAsk => 'Çalıştırmadan önce sor';

  @override
  String get commandAskHint => 'Bir şeyi değiştiren veya silen komutlar için';

  @override
  String get commandChanges => 'Bir şeyi değiştirir, uygulama önce sorar';

  @override
  String get commandForMac =>
      'Bu komut sunucuya değil, Mac\'inizin terminaline yazılır.';

  @override
  String get commandNotConnected =>
      'Şu an bağlı sunucu yok. Komutu kopyalayabilirsiniz.';

  @override
  String get commandInsert => 'Yapıştır';

  @override
  String get commandRun => 'Çalıştır';

  @override
  String commandConfirm(String server) {
    return '“$server” üzerinde çalıştırılsın mı?';
  }

  @override
  String commandTarget(String server) {
    return 'Gideceği yer: $server';
  }

  @override
  String get commandNoMatches =>
      'Bir şey bulunamadı. Başka komutları “Paketler” kısmından açabilirsiniz.';

  @override
  String get packs => 'Paketler';

  @override
  String get packAlwaysOn => 'Her zaman açık';

  @override
  String packCount(int count) {
    return '$count komut';
  }

  @override
  String get copy => 'Kopyala';

  @override
  String get copied => 'Kopyalandı';

  @override
  String get appearance => 'Görünüş';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Açık';

  @override
  String get themeDark => 'Koyu';

  @override
  String get terminalAlwaysDark => 'Terminal hep koyu kalsın';

  @override
  String get openSection => 'Açık olanlar';

  @override
  String get trust => 'Güven';

  @override
  String get cancel => 'Vazgeç';

  @override
  String get hostKeyUnknownTitle => 'Bu sunucuya güveniyor musunuz?';

  @override
  String hostKeyUnknownBody(String host) {
    return '$host adresine ilk defa bağlanıyorsunuz. Parmak izini biliyorsanız karşılaştırın.';
  }

  @override
  String get hostKeyChangedTitle => 'Dikkat: Anahtar değişmiş';

  @override
  String hostKeyChangedBody(String host) {
    return '$host kendini eskisinden farklı bir anahtarla tanıtıyor. Bu, sunucu yeniden kurulunca olur; fakat bir hücum da olabilir. Bağlantı durduruldu.\n\nSunucuyu siz mi yeniden kurdunuz? O zaman “Düzenle” kısmından eski parmak izini unutturabilirsiniz.';
  }

  @override
  String get failureUnreachable => 'Sunucuya ulaşılamıyor';

  @override
  String get failureAuth => 'Giriş reddedildi';

  @override
  String get failureOther => 'Bağlanılamadı';

  @override
  String get keyLeft => 'Sol ok';

  @override
  String get keyDown => 'Aşağı ok';

  @override
  String get keyUp => 'Yukarı ok';

  @override
  String get keyRight => 'Sağ ok';

  @override
  String get hideKeyboard => 'Klavyeyi gizle';

  @override
  String get reconnecting => 'Bağlantı koptu. Yeniden bağlanılıyor …';

  @override
  String get failureInterrupted => 'Sunucu bağlantıyı kesti';

  @override
  String get failureBadKey => 'Anahtar bozuk veya tanınmayan bir biçimde';

  @override
  String passwordFor(String name) {
    return '$name için şifre';
  }

  @override
  String passphraseFor(String name) {
    return '$name için anahtar şifresi';
  }

  @override
  String get password => 'Şifre';

  @override
  String get passphrase => 'Anahtar şifresi';

  @override
  String get wrongPassword => 'Şifre yanlış';

  @override
  String get wrongPassphrase => 'Anahtar şifresi yanlış';

  @override
  String get passwordRejected => 'Sunucu şifreyi kabûl etmedi';

  @override
  String get paneFiles => 'Dosyalar (SFTP)';

  @override
  String get fieldLogin => 'Giriş';

  @override
  String get loginPasswordSaved => 'Şifre kayıtlı';

  @override
  String loginKeyNamed(String name) {
    return 'Anahtar “$name”';
  }

  @override
  String get loginAsked => 'Şifre sorulacak';

  @override
  String get statusReady => 'Henüz bağlanılmadı';

  @override
  String statusConnected(String time) {
    return 'Bağlandı: $time';
  }

  @override
  String statusClosed(String time) {
    return 'Kapandı: $time';
  }

  @override
  String get statusFailed => 'Bağlı değil';

  @override
  String get statusConnecting => 'Bağlanılıyor …';

  @override
  String get statusReconnecting => 'Yeniden bağlanılıyor …';

  @override
  String get statusWaiting => 'Sizi bekliyor';

  @override
  String get thisMac => 'Bu Mac';

  @override
  String get refresh => 'Yenile';

  @override
  String get homeFolder => 'Ana klasör';

  @override
  String get newFolder => 'Yeni klasör';

  @override
  String get upload => 'Yükle';

  @override
  String get download => 'İndir';

  @override
  String uploadFile(String name) {
    return '$name dosyasını yükle';
  }

  @override
  String downloadFile(String name) {
    return '$name dosyasını indir';
  }

  @override
  String moreFor(String name) {
    return '$name için diğerleri';
  }

  @override
  String get rename => 'Adını değiştir';

  @override
  String get editText => 'Düzenle';

  @override
  String get emptyFolder => 'Klasör boş';

  @override
  String get tryAgain => 'Bir daha dene';

  @override
  String get close => 'Kapat';

  @override
  String get dismiss => 'Gizle';

  @override
  String today(String time) {
    return 'Bugün, $time';
  }

  @override
  String get localFolderFailed => 'Uygulamanın bu klasörü okumasına izin yok';

  @override
  String get nameInvalid => 'İsimde eğik çizgi (/) olamaz';

  @override
  String get replace => 'Değiştir';

  @override
  String replaceTitle(String name) {
    return '“$name” orada zaten var';
  }

  @override
  String get replaceFileBody => 'Oradaki dosyanın üzerine yazılır.';

  @override
  String get replaceFolderBody =>
      'Klasörler birleştirilir. Aynı isimli dosyaların üzerine yazılır, diğerleri olduğu gibi kalır.';

  @override
  String deleteFileTitle(String name) {
    return '“$name” silinsin mi?';
  }

  @override
  String get deleteFileBody => 'Sunucuda silinen dosya geri getirilemez.';

  @override
  String get deleteFolderBody =>
      'Klasör, içindeki her şeyle beraber silinir ve sunucudan geri getirilemez.';

  @override
  String transfersWaiting(int count) {
    return '$count dosya sırada';
  }

  @override
  String get fileNotFound => 'Bu, sunucuda artık yok';

  @override
  String get fileDenied => 'Sunucuda bunun için izniniz yok';

  @override
  String get fileExists => 'Bu isimde bir şey zaten var';

  @override
  String get fileChanged => 'Dosya bu arada değişmiş';

  @override
  String get fileChangedBody =>
      'Siz açtıktan sonra dosyayı biri veya sunucudaki bir program değiştirdi. Üzerine yazarsanız o değişiklik kaybolur.';

  @override
  String get overwrite => 'Üzerine yaz';

  @override
  String get fileNotText =>
      'Bu bir metin dosyası değil veya düzenlemek için fazla büyük';

  @override
  String get fileUnsupported => 'Bu sunucu dosyalara erişim vermiyor (SFTP)';

  @override
  String get fileLost => 'Sunucuyla bağlantı yok';

  @override
  String get fileOther => 'Olmadı';

  @override
  String get saved => 'Kaydedildi';

  @override
  String get discard => 'Sil';

  @override
  String get discardTitle => 'Değişiklikler silinsin mi?';

  @override
  String get discardBody => 'Henüz kaydetmediniz.';

  @override
  String get mixedLineBreaks =>
      'Bu dosyada satır sonları karışık. Kaydederken hepsi aynı yapılır.';

  @override
  String get failureInterruptedHint =>
      'Birçok sunucu, yanlış girişlerden sonra kısa bir müddet kapıyı kapatır. Biraz bekleyip bir daha deneyin.';

  @override
  String importWithJump(String name) {
    return '$name üzerinden';
  }

  @override
  String importWithPorts(int count) {
    return '$count port';
  }

  @override
  String get panePorts => 'Portlar';

  @override
  String get portAdd => 'Port yönlendir';

  @override
  String get portEdit => 'Yönlendirmeyi değiştir';

  @override
  String get portsEmpty => 'Henüz yönlendirme yok';

  @override
  String get portsEmptyHint =>
      'Sunucudaki bir web sayfasını veya veritabanını, sanki burada çalışıyormuş gibi bu cihazda açın.';

  @override
  String get portsBackgroundHint =>
      'Yönlendirmeler yalnız uygulama açıkken çalışır.';

  @override
  String get portDialogHint =>
      'Sunucudaki servis bundan sonra bu cihazda 127.0.0.1 adresinde açılır, hem de yalnız burada.';

  @override
  String get portRemote => 'Sunucudaki port';

  @override
  String get portLocal => 'Bu cihazdaki port';

  @override
  String get portHost => 'Sunucudan bakınca adres';

  @override
  String get portHostHint => '“localhost” sunucunun kendisidir.';

  @override
  String get portName => 'İsim (mecburî değil)';

  @override
  String portOpen(String address) {
    return 'Açık: $address';
  }

  @override
  String get portOff => 'Kapalı';

  @override
  String get portWaiting => 'Sunucuya bağlanınca başlar';

  @override
  String get portCopy => 'Adresi kopyala';

  @override
  String portCopied(String address) {
    return '$address kopyalandı';
  }

  @override
  String portInUse(int port) {
    return '$port numaralı port bu cihazda zaten kullanılıyor. Başka bir port seçin.';
  }

  @override
  String portNotAllowed(int port) {
    return '$port numaralı port bu cihazda yasak. 1024 veya daha büyüğünü seçin.';
  }

  @override
  String get portDenied =>
      'Sunucu yönlendirmeye izin vermiyor (AllowTcpForwarding).';

  @override
  String portNoAnswer(String target) {
    return '$target cevap vermedi. Servis çalışıyor mu?';
  }

  @override
  String get portOther => 'Yönlendirme olmadı';

  @override
  String get fieldJump => 'Hangi yoldan';

  @override
  String get jumpDirect => 'Doğrudan';

  @override
  String get fieldJumpHint =>
      'Uygulama önce bu sunucuya bağlanır, oradan da asıl sunucuya geçer.';

  @override
  String deleteServerJump(int count) {
    return 'Şimdiye kadar $count sunucuya bunun üzerinden gidiliyordu, bundan sonra doğrudan bağlanılacak.';
  }

  @override
  String get failureForwarding => 'Ara sunucu geçit vermiyor';

  @override
  String failureForwardingHint(String name) {
    return '“$name” sunucusuna giderken ara sunucu yönlendirmeyi reddetti. Orada “AllowTcpForwarding yes” ayarı bulunmalı.';
  }

  @override
  String failureAtJump(String name) {
    return 'Mesele “$name” adlı ara sunucuda.';
  }

  @override
  String get passwordPromptHint =>
      'Anahtarla mı giriyorsunuz? O zaman anahtarı “Sunucuyu düzenle” kısmında seçin.';

  @override
  String get passphrasePromptHint =>
      'Bu anahtarın kendi şifresi var. Bu, sunucunun şifresi değildir.';

  @override
  String failureAuthHint(String user) {
    return 'Sunucu, “$user” adlı kullanıcıyı bu anahtarla içeri almıyor. Kullanıcı adı ve anahtar doğru mu, bir bakın.';
  }

  @override
  String get rememberSecret => 'Hatırla';

  @override
  String get connect => 'Bağlan';

  @override
  String get show => 'Göster';

  @override
  String get hide => 'Gizle';

  @override
  String get open => 'Aç';

  @override
  String get save => 'Kaydet';

  @override
  String get edit => 'Düzenle';

  @override
  String get delete => 'Sil';

  @override
  String get add => 'Ekle';

  @override
  String get more => 'Diğerleri';

  @override
  String get newServer => 'Yeni sunucu';

  @override
  String get editServer => 'Sunucuyu düzenle';

  @override
  String get fieldIcon => 'İkon';

  @override
  String get fieldName => 'İsim';

  @override
  String get fieldNameHint => 'Boş bırakırsanız burada adres yazar';

  @override
  String get fieldGroup => 'Grup';

  @override
  String get fieldHost => 'Adres';

  @override
  String get fieldPort => 'Port';

  @override
  String get fieldUser => 'Kullanıcı';

  @override
  String get fieldRequired => 'Burası boş kaldı';

  @override
  String get fieldHostInvalid => 'Boşluk olmadan, yalnız adres';

  @override
  String get fieldPortInvalid => '1 ile 65535 arası';

  @override
  String get loginPassword => 'Şifre';

  @override
  String get loginKey => 'Anahtar';

  @override
  String get passwordOptional => 'Boş bırakırsanız uygulama bağlanırken sorar';

  @override
  String get passwordKept => 'Kayıtlı. Aynı kalsın istiyorsanız boş bırakın';

  @override
  String get keyChoose => 'Anahtar seç';

  @override
  String get keyNone => 'Henüz kayıtlı anahtar yok';

  @override
  String get tmuxTitle => 'tmux ile devam et';

  @override
  String get tmuxHint =>
      'Bağlantı kopsa bile oturumunuz sunucuda devam eder. Bunun için orada tmux kurulu olmalı.';

  @override
  String get forgetHostKey => 'Parmak izini unut';

  @override
  String get forgetHostKeyBody =>
      'Bir dahaki bağlantıda uygulama yeni parmak izini gösterir ve size sorar. Bunu ancak niçin değiştiğini biliyorsanız yapın.';

  @override
  String get forget => 'Unut';

  @override
  String get forgotHostKey => 'Parmak izi unutuldu';

  @override
  String deleteServerTitle(String name) {
    return '$name silinsin mi?';
  }

  @override
  String get deleteServerBody =>
      'Kayıt ve giriş bilgileri uygulamadan silinir. Sunucunun kendisinde hiçbir şey değişmez.';

  @override
  String get keysTitle => 'Anahtarlar';

  @override
  String get keysHint =>
      'Gizli SSH anahtarlarınız, bu cihazda şifreli olarak durur';

  @override
  String get keyAdd => 'Anahtar ekle';

  @override
  String get keyCreate => 'Yeni anahtar yap';

  @override
  String get keyCreatePrivate =>
      'Burada kalır: bu cihazda, uygulamanın içinde, şifreli olarak. Onu hiç kimseye vermezsiniz.';

  @override
  String get keyCreatePublic =>
      'Sunucuya konur. Gizli değildir. Hazır olunca kopyalayabilirsiniz.';

  @override
  String get keyCreated => 'Anahtar hazır';

  @override
  String get publicKey => 'Açık anahtar';

  @override
  String get publicKeyHint =>
      'Sunucu bu anahtarı tanımalı, yoksa sizi içeri almaz. Eskisi gibi bağlanın, komutu terminale yapıştırın ve Enter\'a basın. Komut, anahtarı ~/.ssh/authorized_keys dosyasına ekler.';

  @override
  String get publicKeyCopyCommand => 'Sunucu için komutu kopyala';

  @override
  String get publicKeyCopy => 'Yalnız anahtarı kopyala';

  @override
  String get create => 'Yap';

  @override
  String get done => 'Tamam';

  @override
  String get keyFromFile => 'Dosyadan al';

  @override
  String get keyPath => 'Veya dosya yolunu yazın';

  @override
  String get keyPathNotFound => 'Böyle bir dosya yok';

  @override
  String get keyPathLoad => 'Al';

  @override
  String get keyPem => 'Gizli anahtar';

  @override
  String get keyPemHint => '-----BEGIN ile başlar';

  @override
  String get keyInvalid => 'Bu, desteklenen bir gizli anahtar değil';

  @override
  String get keyLocked => 'Kendi şifresi var';

  @override
  String get keyPassphraseHint => 'Boş bırakırsanız uygulama bağlanırken sorar';

  @override
  String keyUsedBy(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sunucuda kullanılıyor',
      zero: 'Kullanılmıyor',
    );
    return '$_temp0';
  }

  @override
  String deleteKeyTitle(String name) {
    return '$name silinsin mi?';
  }

  @override
  String deleteKeyBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Bu anahtarı $count sunucu kullanıyor, bundan sonra şifre sorarlar.',
      zero: 'Bu anahtarı hiçbir sunucu kullanmıyor.',
    );
    return '$_temp0 Silinen anahtar geri getirilemez.';
  }

  @override
  String get dataSection => 'Bilgileriniz';

  @override
  String get importTitle => 'İçe aktar';

  @override
  String get importHint => 'Sunucuları başka programlardan alın';

  @override
  String get importTermiusHint => 'Sunucular, şifreler ve anahtarlar';

  @override
  String get importTermiusFilesHint =>
      'export.json ile anahtarları beraber seçin';

  @override
  String get importTermiusHelp =>
      'Termius bilgileri dışarı vermiyor. Ücretsiz termius-export programı bilgilerinizi bu Mac\'te okur, internete hiçbir şey göndermez. Çalıştırmak için uv lâzımdır.';

  @override
  String get importTermiusStep1 =>
      'Termius\'u kapatın. Komutu kopyalayıp Terminal\'de çalıştırın.';

  @override
  String get importTermiusStep2 =>
      'Mac, Anahtar Zinciri için izin ister. Mac şifrenizi yazıp “İzin Ver” düğmesine basın.';

  @override
  String get importTermiusStep3 =>
      'Yeni yapılan termius-export klasörünü burada seçin.';

  @override
  String get importTermiusWarning =>
      'O klasörde şifreleriniz ve anahtarlarınız açıkça okunur hâldedir. İçe aktardıktan sonra klasörü hemen silin.';

  @override
  String get copyCommand => 'Komutu kopyala';

  @override
  String get chooseFolder => 'Klasör seç';

  @override
  String get importLoginAdded => 'Eksik olan tamamlanır';

  @override
  String get importLoginReplaced => 'Giriş bilgileri değiştirilir';

  @override
  String importLooseKeys(int count) {
    return '$count anahtar daha';
  }

  @override
  String importConfirmKeys(int count) {
    return '$count anahtarı al';
  }

  @override
  String importDoneKeys(int count) {
    return '$count anahtar alındı';
  }

  @override
  String get importTabbyHint => 'config.yaml dosyası';

  @override
  String get importSshFolderHint =>
      '.ssh klasöründe “Aç” düğmesine basmak kâfi';

  @override
  String get importSshFilesHint =>
      'config, anahtarlar ve known_hosts dosyalarını beraber seçin';

  @override
  String get importOther => 'Başka dosya';

  @override
  String get importOtherHint => 'Kendiliğinden tanınır';

  @override
  String get importFailed =>
      'İçinde sunucu bulunamadı. Doğru dosya mı, bir bakın.';

  @override
  String get importOpenVault => 'Tabby kasasını aç';

  @override
  String get importOpenVaultHint => 'Şifreleri de alır';

  @override
  String get importVaultPassword => 'Tabby\'deki kasa şifresi';

  @override
  String get importAllLocked =>
      'Bu dosya baştan sona şifreli. Önce kasayı açın.';

  @override
  String get importNothing => 'Sunucu bulunamadı';

  @override
  String get importAddKeys => 'Anahtar dosyalarını ekle';

  @override
  String importAddKeysHint(String names) {
    return 'Eksik olanlar: $names';
  }

  @override
  String importWithKey(String name) {
    return 'Anahtar $name';
  }

  @override
  String get importWithPassword => 'şifresiyle';

  @override
  String importKeyMissing(String name) {
    return '$name anahtarı eksik';
  }

  @override
  String get importExists => 'zaten var';

  @override
  String importNotes(int count) {
    return '$count not';
  }

  @override
  String importConfirm(int count) {
    return '$count sunucuyu al';
  }

  @override
  String importDone(int count) {
    return '$count sunucu alındı';
  }

  @override
  String get noteJumpHost =>
      'Ara sunucu bulunamadı veya arka arkaya birkaç tane var';

  @override
  String get notePortForwarding =>
      'Yalnız sunucudan bu cihaza olan yönlendirmeler alınır';

  @override
  String get noteProxy => 'Proxy desteklenmiyor';

  @override
  String get noteNoHost => 'Adresi olmadığı için atlandı';

  @override
  String get noteNotSsh => 'SSH bağlantısı olmadığı için atlandı';

  @override
  String get noteInclude => 'Bağlı dosya, seçilenlerin dışında kalıyor';

  @override
  String get noteMatch => 'Match kısmı dikkate alınmaz';

  @override
  String get noteKeyUnusable => 'Anahtar tanınmayan bir biçimde';

  @override
  String get importCsv => 'Tablo (CSV)';

  @override
  String get importCsvHint => 'Her satırda bir sunucu, meselâ Excel\'den';

  @override
  String get importMore => 'Başka programlar';

  @override
  String get importExperimental => 'deneme hâlinde';

  @override
  String get importMoreHint =>
      'Her programın hakikî dosyasıyla değil, benzer misallerle denendi. Onun için aşağıdaki listeye iyice bakın.';

  @override
  String get importElectermHint => 'Yer imlerini .json olarak dışa aktarın';

  @override
  String get importFileZillaHint =>
      'Dosya → Dışa aktar, yalnız SFTP sunucuları';

  @override
  String get importITermHint => 'ssh başlatan profilleri JSON olarak kaydedin';

  @override
  String get importMobaHint => 'Oturumları .mxtsessions olarak dışa aktarın';

  @override
  String get importMRemoteHint => 'confCons.xml dosyası';

  @override
  String get importPuttyHint =>
      'regedit içinde HKEY_CURRENT_USER\\Software\\SimonTatham kısmını dışa aktarın. Anahtarları (.ppk) da beraber seçin';

  @override
  String get importRemminaHint => '~/.local/share/remmina içindeki dosyalar';

  @override
  String get importCrtHint => 'Tools → Export Settings, .xml olarak';

  @override
  String get importWindowsTerminalHint =>
      'İçinde ssh başlatan profiller olan settings.json';

  @override
  String get importWinScpHint => 'Ayarları dışa aktarın (WinSCP.ini)';

  @override
  String get importXshellHint => 'Dosya → Dışa aktar (.xts) veya tek tek .xsh';

  @override
  String get notePasswordLocked =>
      'Şifre okunamıyor. Uygulama ilk bağlantıda sorar';

  @override
  String get noteFileEncrypted =>
      'Dosya baştan sona şifreli. Programda bir defa şifresiz kaydedin';

  @override
  String get csvColumns => 'Sütunları eşleştir';

  @override
  String get csvColumnsHint => 'Yanlış tanınan bir şey varsa';

  @override
  String get csvHostMissing => 'Adresin hangi sütunda olduğunu seçin';

  @override
  String get csvNoColumn => 'Yok';

  @override
  String csvColumn(int number) {
    return 'Sütun $number';
  }

  @override
  String get csvHost => 'Adres';

  @override
  String get csvName => 'İsim';

  @override
  String get csvPort => 'Port';

  @override
  String get csvUser => 'Kullanıcı';

  @override
  String get csvPassword => 'Şifre';

  @override
  String get csvGroup => 'Grup';

  @override
  String get syncTitle => 'Eşitleme ve yedek';

  @override
  String get syncHint => 'Bütün cihazlarda aynı bilgiler';

  @override
  String get syncNeedsYou => 'Bir kayıt yeri sizi bekliyor';

  @override
  String get syncIntro =>
      'Eşitleme sayesinde sunucularınız, anahtarlarınız ve komutlarınız bütün cihazlarınızda aynı olur. Hepsi daha önce bu cihazda şifrelenir. Bunun için bir ana şifre lâzımdır.';

  @override
  String get syncSetPassword => 'Ana şifreyi seç';

  @override
  String get syncChangePassword => 'Ana şifreyi değiştir';

  @override
  String get syncPassword => 'Ana şifre';

  @override
  String get syncPasswordRepeat => 'Ana şifre, bir daha';

  @override
  String get syncPasswordOld => 'Şimdiki ana şifre';

  @override
  String get syncPasswordAdvice =>
      'En iyisi rastgele altı kelimedir. Unutursanız hiç kimse yenileyemez, onun için bir kâğıda yazın.';

  @override
  String get syncPasswordWeak => 'Tahmin etmesi hâlâ kolay';

  @override
  String get syncPasswordGood => 'İyi';

  @override
  String get syncPasswordStrong => 'Kuvvetli';

  @override
  String get syncPasswordDifferent => 'Yazdıklarınız birbirini tutmuyor';

  @override
  String get syncPasswordChanged =>
      'Ana şifre değişti. Diğer cihazlarınız bir dahaki eşitlemede soracak. Yeni bir yedek de kaydedin.';

  @override
  String get syncAllDone => 'Her şey yerli yerinde';

  @override
  String get syncRunning => 'Eşitleniyor';

  @override
  String get syncNoPlaces => 'Henüz kayıt yeri yok';

  @override
  String get syncNoPlacesHint => 'Bilgileriniz yalnız bu cihazda duruyor';

  @override
  String get syncWaiting => 'Eşitlemeyi bekliyor';

  @override
  String get syncNow => 'Şimdi eşitle';

  @override
  String syncLastAt(String time) {
    return 'Son eşitleme: $time';
  }

  @override
  String get syncAddPlace => 'Kayıt yeri ekle';

  @override
  String get syncAddPlaceHint =>
      'Oraya yalnız şifreli bir dosya konur. İki yer seçerseniz, biri bozulsa bile bilgileriniz durur.';

  @override
  String get syncNewPlace => 'Yeni sunucu veya Storage Box';

  @override
  String get syncNewPlaceHint =>
      'Önce sunucu olarak ekleyin, sonra burada seçin';

  @override
  String get syncRemovePlace => 'Artık burayla eşitleme';

  @override
  String get syncRemovePlaceHint =>
      'Bu, bütün cihazlarınız için geçerlidir. Sunucudaki şifreli dosya yerinde kalır.';

  @override
  String get syncUnreachable => 'Ulaşılamıyor';

  @override
  String get syncAuthFailed => 'Giriş reddedildi';

  @override
  String get syncNoLogin => 'Giriş bilgileri eksik';

  @override
  String get syncHostKeyUnknown => 'Parmak izini tasdik edin';

  @override
  String get syncHostKeyChanged => 'Parmak izi değişmiş';

  @override
  String get syncHostKeyChangedHint =>
      'Sunucu kendini eskisinden farklı tanıtıyor. Terminal\'den bir defa bağlanın, neyin değiştiğini orada görürsünüz.';

  @override
  String get syncNoFiles => 'Dosyalara erişilemiyor';

  @override
  String get syncPasswordNeeded => 'Ana şifre farklı';

  @override
  String get syncPasswordNeededHint =>
      'Bu kayıt yerinde geçerli olan ana şifreyi yazın. Bundan sonra bu cihazda da o geçerli olur.';

  @override
  String get syncNewerApp => 'Bu cihazda Bitsky\'yi güncelleyin';

  @override
  String get syncDamaged => 'Dosya bozuk';

  @override
  String get syncDamagedHint =>
      '~/.bitsky/vault.bin dosyası açılamıyor, onun için ona dokunulmadı. Sunucuda adını değiştirin, uygulama bir dahaki eşitlemede yenisini yapar.';

  @override
  String get syncFailed => 'Olmadı';

  @override
  String get backupSection => 'Yedek dosyası';

  @override
  String get backupSave => 'Yedek kaydet';

  @override
  String get backupNever => 'Zor günler ve yeni bir cihaz için';

  @override
  String backupLast(String date) {
    return 'Son yedek: $date';
  }

  @override
  String get backupSaved =>
      'Kaydedildi. Dosyayı meselâ kendinize mail ile gönderin. Ana şifre olmadan hiç kimse okuyamaz.';

  @override
  String get backupOpen => 'Yedeği aç';

  @override
  String get backupOpenHint => 'Eksik olan eklenir, daha yeni olan kalır';

  @override
  String get backupPassword => 'Yedeğin ana şifresi';

  @override
  String get backupWrong => 'Ana şifre yanlış veya dosya bozuk';

  @override
  String get backupInvalid => 'Bu bir Bitsky yedeği değil';

  @override
  String get backupDone => 'Yedek alındı';

  @override
  String get lockSection => 'Emniyet';

  @override
  String get lockTitle => 'Uygulama kilidi';

  @override
  String get lockHint =>
      'Bitsky yalnız yüzünüz, parmak iziniz veya cihazın şifresiyle açılır. Bağlantılar devam eder.';

  @override
  String get lockWhen => 'Ne zaman kilitlensin';

  @override
  String get lockImmediately => 'Çıkar çıkmaz';

  @override
  String get lockMinute => '1 dakika sonra';

  @override
  String get lockFiveMinutes => '5 dakika sonra';

  @override
  String get lockStart => 'Yalnız uygulama açılırken';

  @override
  String get lockNoDeviceCode =>
      'Önce cihazınızın ayarlarından bir ekran şifresi koyun';

  @override
  String get lockReason => 'Siz olduğunuzu tasdik edin';

  @override
  String get lockReasonMac => 'sunucularınızı göstermek';

  @override
  String get lockScreenTitle => 'Bitsky kilitli';

  @override
  String get unlock => 'Kilidi aç';

  @override
  String get noteUserGuessed => 'Kullanıcı yazılmamıştı, onun için dolduruldu';

  @override
  String get vaultBrokenTitle => 'Bilgileriniz açılamıyor';

  @override
  String get vaultBrokenBody =>
      'Anahtarı kayıp veya dosya bozuk. Az önce Anahtar Zinciri\'ne izin vermediyseniz bir daha deneyin.';

  @override
  String get retry => 'Bir daha dene';

  @override
  String get startOver => 'Baştan başla';

  @override
  String get startOverBody =>
      'Uygulama boş olarak başlar. Eski dosya cihazda kalır, fakat artık kullanılmaz.';

  @override
  String get aboutSection => 'Bitsky hakkında';

  @override
  String aboutVersion(String version) {
    return 'Sürüm $version';
  }

  @override
  String get aboutPrivacy => 'Mahremiyet';

  @override
  String get aboutPrivacyHint => 'Bitsky hiçbir bilgi toplamaz';

  @override
  String get aboutSource => 'Kaynak kodu';

  @override
  String get aboutSourceHint => 'Bitsky ücretsizdir ve kodu herkese açıktır';

  @override
  String get aboutLicenses => 'Lisanslar';

  @override
  String get aboutLicensesHint => 'Bitsky hangi hür programlardan yapıldı';
}
