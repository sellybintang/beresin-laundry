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
    private var berkas: Berkas? = null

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
                "androidId" -> result.success(
                    Settings.Secure.getString(contentResolver, Settings.Secure.ANDROID_ID) ?: "",
                )
                "versiAplikasi" -> {
                    val info = packageManager.getPackageInfo(packageName, 0)
                    val kode = if (Build.VERSION.SDK_INT >= 28) info.longVersionCode else {
                        @Suppress("DEPRECATION") info.versionCode.toLong()
                    }
                    result.success(mapOf("nama" to (info.versionName ?: ""), "kode" to kode))
                }
                "sidikSertifikat" -> result.success(sidikSertifikat())
                "kirimEmail" -> {
                    // US-101 KP4: alamat tujuan dari aplikasi (P-28).
                    val kepada = call.argument<String>("kepada") ?: ""
                    val subjek = call.argument<String>("subjek") ?: ""
                    val isi = call.argument<String>("isi") ?: ""
                    // Sebagian aplikasi email mengabaikan EXTRA_SUBJECT/TEXT
                    // pada ACTION_SENDTO (subjek & isi kosong, uji Sprint 6).
                    // Cara yang dibaca semua aplikasi: ACTION_SEND dengan
                    // pemilih mailto:, plus subjek & isi di dalam URI mailto.
                    val mailto = Uri.parse(
                        "mailto:" + Uri.encode(kepada, "@") +
                            "?subject=" + Uri.encode(subjek) +
                            "&body=" + Uri.encode(isi),
                    )
                    val i = Intent(Intent.ACTION_SEND)
                        .putExtra(Intent.EXTRA_EMAIL, arrayOf(kepada))
                        .putExtra(Intent.EXTRA_SUBJECT, subjek)
                        .putExtra(Intent.EXTRA_TEXT, isi)
                    i.selector = Intent(Intent.ACTION_SENDTO, mailto)
                    try {
                        startActivity(i)
                        result.success(true)
                    } catch (e: Exception) {
                        result.success(false)
                    }
                }
                "mulaiUlang" -> {
                    // Setelah pulihkan backup: buka ulang aplikasi dari awal.
                    result.success(null)
                    val i = packageManager.getLaunchIntentForPackage(packageName)!!
                        .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TASK)
                    startActivity(i)
                    Runtime.getRuntime().exit(0)
                }
                else -> result.notImplemented()
            }
        }
        val b = Berkas(this)
        berkas = b
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "id.beresin.laundry/berkas",
        ).setMethodCallHandler(b)
    }

    @Deprecated("Dipakai pemilih berkas")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode == Berkas.KODE_PILIH) berkas?.hasilPilih(resultCode, data)
    }

    /** SHA-256 sertifikat penanda tangan APK, hex huruf kecil (L-04). */
    private fun sidikSertifikat(): String? = try {
        val sertifikat = if (Build.VERSION.SDK_INT >= 28) {
            val info = packageManager.getPackageInfo(
                packageName,
                android.content.pm.PackageManager.GET_SIGNING_CERTIFICATES,
            )
            info.signingInfo?.apkContentsSigners?.firstOrNull()
        } else {
            @Suppress("DEPRECATION")
            packageManager.getPackageInfo(
                packageName,
                @Suppress("DEPRECATION") android.content.pm.PackageManager.GET_SIGNATURES,
            ).signatures?.firstOrNull()
        }
        sertifikat?.let { s ->
            java.security.MessageDigest.getInstance("SHA-256").digest(s.toByteArray())
                .joinToString("") { "%02x".format(it) }
        }
    } catch (e: Exception) {
        null
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray,
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode == Berkas.KODE_IZIN) {
            berkas?.hasilIzin(
                grantResults.isNotEmpty() &&
                    grantResults[0] == android.content.pm.PackageManager.PERMISSION_GRANTED,
            )
        }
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
