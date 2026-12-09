package id.beresin.laundry

import android.Manifest
import android.annotation.SuppressLint
import android.app.Activity
import android.bluetooth.BluetoothAdapter
import android.bluetooth.BluetoothDevice
import android.bluetooth.BluetoothManager
import android.bluetooth.BluetoothSocket
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.provider.Settings
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.util.UUID

/**
 * Kanal `id.beresin.laundry/printer` (lib/platform/printer_bluetooth.dart):
 * printer thermal Bluetooth klasik (SPP) yang sudah dipasangkan di HP
 * (US-1101). Tanpa pencarian perangkat, jadi cukup izin BLUETOOTH_CONNECT.
 */
class PrinterBluetooth(private val activity: Activity) : MethodChannel.MethodCallHandler {
    companion object {
        const val KODE_IZIN = 7101
        private val SPP: UUID = UUID.fromString("00001101-0000-1000-8000-00805F9B34FB")
    }

    private var hasilIzin: MethodChannel.Result? = null
    private val utama = Handler(Looper.getMainLooper())

    private val adapter: BluetoothAdapter?
        get() = (activity.getSystemService(Context.BLUETOOTH_SERVICE) as? BluetoothManager)?.adapter

    private fun punyaIzin(): Boolean =
        Build.VERSION.SDK_INT < Build.VERSION_CODES.S ||
            activity.checkSelfPermission(Manifest.permission.BLUETOOTH_CONNECT) ==
            PackageManager.PERMISSION_GRANTED

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "adaBluetooth" -> result.success(adapter != null)
            "izin" -> result.success(punyaIzin())
            "mintaIzin" -> mintaIzin(result)
            "aktif" -> result.success(punyaIzin() && adapter?.isEnabled == true)
            "daftar" -> daftar(result)
            "cetak" -> {
                val alamat = call.argument<String>("alamat")
                val data = call.argument<ByteArray>("data")
                if (alamat == null || data == null) {
                    result.error("argumen", "alamat/data kosong", null)
                } else {
                    cetak(alamat, data, result)
                }
            }
            "bukaPengaturan" -> {
                try {
                    activity.startActivity(Intent(Settings.ACTION_BLUETOOTH_SETTINGS))
                } catch (e: Exception) {
                    // abaikan
                }
                result.success(null)
            }
            else -> result.notImplemented()
        }
    }

    private fun mintaIzin(result: MethodChannel.Result) {
        if (punyaIzin()) {
            result.success(true)
            return
        }
        hasilIzin?.success(false)
        hasilIzin = result
        activity.requestPermissions(arrayOf(Manifest.permission.BLUETOOTH_CONNECT), KODE_IZIN)
    }

    fun hasilMintaIzin(diberikan: Boolean) {
        hasilIzin?.success(diberikan)
        hasilIzin = null
    }

    @SuppressLint("MissingPermission")
    private fun daftar(result: MethodChannel.Result) {
        val a = adapter
        if (a == null || !punyaIzin()) {
            result.success(emptyList<Map<String, String>>())
            return
        }
        val hasil = a.bondedDevices.orEmpty().map {
            mapOf("nama" to (it.name ?: it.address), "alamat" to it.address)
        }.sortedBy { it["nama"] }
        result.success(hasil)
    }

    @SuppressLint("MissingPermission")
    private fun cetak(alamat: String, data: ByteArray, result: MethodChannel.Result) {
        val a = adapter
        if (a == null) {
            result.error("tanpa_bluetooth", "HP tidak punya Bluetooth", null)
            return
        }
        if (!punyaIzin()) {
            result.error("izin", "Izin Bluetooth belum diberikan", null)
            return
        }
        if (!a.isEnabled) {
            result.error("mati", "Bluetooth HP mati", null)
            return
        }
        Thread {
            var soket: BluetoothSocket? = null
            try {
                val perangkat = a.getRemoteDevice(alamat)
                soket = sambung(perangkat)
                val keluar = soket.outputStream
                // Dikirim bertahap agar penyangga printer murah tidak penuh.
                var i = 0
                while (i < data.size) {
                    val n = minOf(512, data.size - i)
                    keluar.write(data, i, n)
                    keluar.flush()
                    i += n
                    Thread.sleep(15)
                }
                Thread.sleep(400)
                utama.post { result.success(true) }
            } catch (e: Exception) {
                utama.post { result.error("gagal", e.message ?: "Gagal mencetak", null) }
            } finally {
                try {
                    soket?.close()
                } catch (e: Exception) {
                    // abaikan
                }
            }
        }.start()
    }

    @SuppressLint("MissingPermission")
    private fun sambung(d: BluetoothDevice): BluetoothSocket {
        try {
            val s = d.createRfcommSocketToServiceRecord(SPP)
            s.connect()
            return s
        } catch (e: Exception) {
            // Sebagian printer murah hanya menerima sambungan tanpa enkripsi
            // atau langsung di kanal 1.
        }
        try {
            val s = d.createInsecureRfcommSocketToServiceRecord(SPP)
            s.connect()
            return s
        } catch (e: Exception) {
            // lanjut
        }
        val m = d.javaClass.getMethod("createRfcommSocket", Int::class.javaPrimitiveType)
        val s = m.invoke(d, 1) as BluetoothSocket
        s.connect()
        return s
    }
}
