package gtvi.guide

import android.content.ActivityNotFoundException
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.telephony.TelephonyManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.util.Locale

class MainActivity : FlutterActivity() {
    private val channelName = "gtvi.guide/storefront_geo"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getStorefrontGeo" -> result.success(resolveGeo())
                    "requestNativeReview" -> result.success(openPlayStoreListing())
                    "openStoreReviewPage" -> result.success(openPlayStoreListing())
                    else -> result.notImplemented()
                }
            }
    }

    private fun openPlayStoreListing(): Boolean {
        val pkg = applicationContext.packageName
        return try {
            val marketIntent = Intent(Intent.ACTION_VIEW, Uri.parse("market://details?id=$pkg")).apply {
                addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            }
            startActivity(marketIntent)
            true
        } catch (_: ActivityNotFoundException) {
            try {
                val webIntent = Intent(
                    Intent.ACTION_VIEW,
                    Uri.parse("https://play.google.com/store/apps/details?id=$pkg")
                ).apply {
                    addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                }
                startActivity(webIntent)
                true
            } catch (_: Exception) {
                false
            }
        }
    }

    private fun resolveGeo(): Map<String, String> {
        val tm = getSystemService(Context.TELEPHONY_SERVICE) as? TelephonyManager
        val simCountry = tm?.simCountryIso?.trim()?.uppercase(Locale.US)
        if (!simCountry.isNullOrEmpty() && simCountry.length == 2) {
            return mapOf("countryCode" to simCountry, "source" to "sim")
        }
        val netCountry = tm?.networkCountryIso?.trim()?.uppercase(Locale.US)
        if (!netCountry.isNullOrEmpty() && netCountry.length == 2) {
            return mapOf("countryCode" to netCountry, "source" to "network")
        }
        val localeCountry = Locale.getDefault().country.uppercase(Locale.US).ifEmpty { "US" }
        return mapOf("countryCode" to localeCountry, "source" to "locale")
    }
}
