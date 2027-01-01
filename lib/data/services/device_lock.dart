import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:local_auth_android/local_auth_android.dart';
import 'package:local_auth_darwin/local_auth_darwin.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'device_lock.g.dart';

@Riverpod(keepAlive: true)
DeviceLock deviceLock(Ref ref) => SystemDeviceLock();

enum DeviceCheck {
  passed,
  failed,

  /// Das Gerät selbst hat gar keine Sperre, also gibt es nichts zu prüfen.
  unavailable,
}

abstract interface class DeviceLock {
  /// Prüft mit Gesicht, Fingerabdruck oder Gerätecode, wer davor sitzt.
  Future<DeviceCheck> check(String reason);

  /// Ob Android in der Übersicht der offenen Apps ein Bild dieser App zeigt.
  Future<void> hidePreview({required bool hide});
}

class SystemDeviceLock implements DeviceLock {
  static const _preview = MethodChannel('bitsky/preview');

  final _auth = LocalAuthentication();

  @override
  Future<DeviceCheck> check(String reason) async {
    try {
      if (!await _auth.isDeviceSupported()) return DeviceCheck.unavailable;
      final passed = await _auth.authenticate(
        localizedReason: reason,
        authMessages: const [
          AndroidAuthMessages(signInTitle: 'Bitsky', signInHint: ''),
          IOSAuthMessages(),
        ],
        // Sonst will Android nach dem Gesicht noch einen Tipp auf „OK“.
        sensitiveTransaction: false,
      );
      return passed ? DeviceCheck.passed : DeviceCheck.failed;
    } on LocalAuthException catch (e) {
      return e.code == LocalAuthExceptionCode.noCredentialsSet
          ? DeviceCheck.unavailable
          : DeviceCheck.failed;
    } on PlatformException {
      return DeviceCheck.failed;
    }
  }

  @override
  Future<void> hidePreview({required bool hide}) async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    await _preview.invokeMethod<void>('hide', hide);
  }
}
