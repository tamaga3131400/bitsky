package de.bitsky.app

import android.os.Build
import android.view.WindowManager
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

// Die Abfrage von Fingerabdruck und Gerätecode braucht eine FragmentActivity.
class MainActivity : FlutterFragmentActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "bitsky/preview")
            .setMethodCallHandler { call, result ->
                hidePreview(call.arguments as Boolean)
                result.success(null)
            }
    }

    /** Ob die Übersicht der offenen Apps ein Bild dieser App zeigen darf. */
    private fun hidePreview(hide: Boolean) {
        val secure = WindowManager.LayoutParams.FLAG_SECURE
        when {
            Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU ->
                setRecentsScreenshotEnabled(!hide)
            // Ältere Geräte können nur beides auf einmal, auch Bildschirmfotos.
            hide -> window.addFlags(secure)
            else -> window.clearFlags(secure)
        }
    }
}
