package id.beresin.laundry

import android.annotation.SuppressLint
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.PowerManager
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/**
 * Kanal `id.beresin.laundry/perangkat` (lib/platform/perangkat.dart):
 * panduan penghemat baterai agar notifikasi mesin (US-611) tidak ditahan HP,
 * dan membuka aplikasi telepon. Kanal printer: [PrinterBluetooth].
 */
class MainActivity : FlutterActivity() {
    private var printer: PrinterBluetooth? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val p = PrinterBluetooth(this)
        printer = p
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "id.beresin.laundry/printer",
        ).setMethodCallHandler(p)
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "id.beresin.laundry/perangkat",
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "merek" -> result.success(Build.MANUFACTURER ?: "")
                "bebasOptimasiBaterai" -> {
                    val pm = getSystemService(Context.POWER_SERVICE) as PowerManager
                    result.success(pm.isIgnoringBatteryOptimizations(packageName))
                }
                "mintaBebasOptimasiBaterai" -> {
                    mintaBebasBaterai()
                    result.success(null)
                }
                "bukaInfoAplikasi" -> {
                    bukaInfoAplikasi()
                    result.success(null)
                }
                "bukaMulaiOtomatis" -> result.success(bukaMulaiOtomatis())
                "telepon" -> {
                    // US-704 KP2: buka aplikasi telepon (tanpa izin CALL_PHONE).
                    val no = call.argument<String>("no") ?: ""
                    try {
                        startActivity(Intent(Intent.ACTION_DIAL, Uri.parse("tel:$no")))
                        result.success(true)
                    } catch (e: Exception) {
                        result.success(false)
                    }
                }
                else -> result.notImplemented()
            }
        }
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray,
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode == PrinterBluetooth.KODE_IZIN) {
            printer?.hasilMintaIzin(
                grantResults.isNotEmpty() &&
                    grantResults[0] == android.content.pm.PackageManager.PERMISSION_GRANTED,
            )
        }
    }

    @SuppressLint("BatteryLife")
    private fun mintaBebasBaterai() {
        try {
            startActivity(
                Intent(Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS)
                    .setData(Uri.parse("package:$packageName")),
            )
        } catch (e: Exception) {
            try {
                startActivity(Intent(Settings.ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS))
            } catch (e2: Exception) {
                bukaInfoAplikasi()
            }
        }
    }

    private fun bukaInfoAplikasi() {
        startActivity(
            Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS)
                .setData(Uri.parse("package:$packageName")),
        )
    }

    /** Halaman Autostart khusus merek; false bila tidak ada di HP ini. */
    private fun bukaMulaiOtomatis(): Boolean {
        val kandidat = listOf(
            ComponentName("com.miui.securitycenter", "com.miui.permcenter.autostart.AutoStartManagementActivity"),
            ComponentName("com.coloros.safecenter", "com.coloros.safecenter.permission.startup.StartupAppListActivity"),
            ComponentName("com.coloros.safecenter", "com.coloros.safecenter.startupapp.StartupAppListActivity"),
            ComponentName("com.oppo.safe", "com.oppo.safe.permission.startup.StartupAppListActivity"),
            ComponentName("com.iqoo.secure", "com.iqoo.secure.ui.phoneoptimize.AddWhiteListActivity"),
            ComponentName("com.vivo.permissionmanager", "com.vivo.permissionmanager.activity.BgStartUpManagerActivity"),
            ComponentName("com.transsion.phonemaster", "com.cyin.himgr.autostart.AutoStartActivity"),
            ComponentName("com.huawei.systemmanager", "com.huawei.systemmanager.startupmgr.ui.StartupNormalAppListActivity"),
        )
        for (c in kandidat) {
            try {
                startActivity(Intent().setComponent(c).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
                return true
            } catch (e: Exception) {
                // coba berikutnya
            }
        }
        bukaInfoAplikasi()
        return false
    }
}
