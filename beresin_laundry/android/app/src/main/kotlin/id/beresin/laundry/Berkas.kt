package id.beresin.laundry

import android.Manifest
import android.app.Activity
import android.content.ContentUris
import android.content.ContentValues
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.os.Environment
import android.provider.MediaStore
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.File

/**
 * Kanal `id.beresin.laundry/berkas` (lib/platform/berkas.dart): backup di
 * folder Documents/BeresIn (P-29, US-1201) agar tetap ada walau aplikasi
 * di-uninstall, dan pemilih berkas untuk Pulihkan (US-1203).
 *
 * Android 10+: lewat MediaStore (tanpa izin). Android 8–9: berkas langsung,
 * butuh izin WRITE_EXTERNAL_STORAGE (maxSdk 28).
 */
class Berkas(private val activity: Activity) : MethodChannel.MethodCallHandler {
    companion object {
        const val KODE_PILIH = 7201
        const val KODE_IZIN = 7202
        private const val SUBFOLDER = "BeresIn"
    }

    private var hasilPilihTertunda: MethodChannel.Result? = null
    private var hasilIzinTertunda: MethodChannel.Result? = null

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        try {
            when (call.method) {
                "izinPenyimpanan" -> result.success(izinAda())
                "mintaIzinPenyimpanan" -> {
                    if (izinAda()) {
                        result.success(true)
                    } else {
                        hasilIzinTertunda = result
                        activity.requestPermissions(
                            arrayOf(Manifest.permission.WRITE_EXTERNAL_STORAGE),
                            KODE_IZIN,
                        )
                    }
                }
                "simpanDokumen" -> {
                    val sumber = File(call.argument<String>("sumber")!!)
                    val nama = call.argument<String>("nama")!!
                    result.success(simpan(sumber, nama))
                }
                "daftarDokumen" -> result.success(daftar())
                "hapusDokumen" -> result.success(hapus(call.argument<String>("id")!!))
                "pilihBerkas" -> {
                    hasilPilihTertunda?.success(null)
                    hasilPilihTertunda = result
                    val i = Intent(Intent.ACTION_OPEN_DOCUMENT)
                        .addCategory(Intent.CATEGORY_OPENABLE)
                        .setType("*/*")
                    activity.startActivityForResult(i, KODE_PILIH)
                }
                else -> result.notImplemented()
            }
        } catch (e: Exception) {
            result.error("GAGAL", e.message, null)
        }
    }

    private fun izinAda(): Boolean =
        Build.VERSION.SDK_INT >= 29 ||
            activity.checkSelfPermission(Manifest.permission.WRITE_EXTERNAL_STORAGE) ==
            PackageManager.PERMISSION_GRANTED

    fun hasilIzin(diberikan: Boolean) {
        hasilIzinTertunda?.success(diberikan)
        hasilIzinTertunda = null
    }

    fun hasilPilih(kode: Int, data: Intent?) {
        val r = hasilPilihTertunda ?: return
        hasilPilihTertunda = null
        val uri = data?.data
        if (kode != Activity.RESULT_OK || uri == null) {
            r.success(null)
            return
        }
        try {
            val tujuan = File(activity.cacheDir, "berkas_dipilih.bak")
            activity.contentResolver.openInputStream(uri)!!.use { masuk ->
                tujuan.outputStream().use { masuk.copyTo(it) }
            }
            r.success(tujuan.absolutePath)
        } catch (e: Exception) {
            r.error("GAGAL", e.message, null)
        }
    }

    private fun folderLama(): File =
        File(
            Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOCUMENTS),
            SUBFOLDER,
        )

    /** Mengembalikan id dokumen (uri content:// atau path berkas). */
    private fun simpan(sumber: File, nama: String): String {
        if (Build.VERSION.SDK_INT >= 29) {
            val koleksi = MediaStore.Files.getContentUri(MediaStore.VOLUME_EXTERNAL_PRIMARY)
            val nilai = ContentValues().apply {
                put(MediaStore.MediaColumns.DISPLAY_NAME, nama)
                put(MediaStore.MediaColumns.MIME_TYPE, "application/octet-stream")
                put(
                    MediaStore.MediaColumns.RELATIVE_PATH,
                    "${Environment.DIRECTORY_DOCUMENTS}/$SUBFOLDER",
                )
                put(MediaStore.MediaColumns.IS_PENDING, 1)
            }
            val r = activity.contentResolver
            val uri = r.insert(koleksi, nilai) ?: throw IllegalStateException("Gagal membuat berkas")
            r.openOutputStream(uri)!!.use { keluar -> sumber.inputStream().use { it.copyTo(keluar) } }
            nilai.clear()
            nilai.put(MediaStore.MediaColumns.IS_PENDING, 0)
            r.update(uri, nilai, null, null)
            return uri.toString()
        }
        if (!izinAda()) throw SecurityException("IZIN")
        val folder = folderLama()
        folder.mkdirs()
        val tujuan = File(folder, nama)
        sumber.copyTo(tujuan, overwrite = true)
        return tujuan.absolutePath
    }

    /** Backup buatan aplikasi ini (instalasi ini) di Documents/BeresIn. */
    private fun daftar(): List<Map<String, Any>> {
        val hasil = mutableListOf<Map<String, Any>>()
        if (Build.VERSION.SDK_INT >= 29) {
            val koleksi = MediaStore.Files.getContentUri(MediaStore.VOLUME_EXTERNAL_PRIMARY)
            val kolom = arrayOf(
                MediaStore.MediaColumns._ID,
                MediaStore.MediaColumns.DISPLAY_NAME,
                MediaStore.MediaColumns.SIZE,
                MediaStore.MediaColumns.DATE_MODIFIED,
            )
            activity.contentResolver.query(
                koleksi,
                kolom,
                "${MediaStore.MediaColumns.RELATIVE_PATH} LIKE ?",
                arrayOf("${Environment.DIRECTORY_DOCUMENTS}/$SUBFOLDER%"),
                null,
            )?.use { c ->
                while (c.moveToNext()) {
                    hasil.add(
                        mapOf(
                            "id" to ContentUris.withAppendedId(koleksi, c.getLong(0)).toString(),
                            "nama" to (c.getString(1) ?: ""),
                            "ukuran" to c.getLong(2),
                            "waktu" to c.getLong(3) * 1000,
                        ),
                    )
                }
            }
            return hasil
        }
        if (!izinAda()) return hasil
        folderLama().listFiles()?.forEach { f ->
            hasil.add(
                mapOf(
                    "id" to f.absolutePath,
                    "nama" to f.name,
                    "ukuran" to f.length(),
                    "waktu" to f.lastModified(),
                ),
            )
        }
        return hasil
    }

    private fun hapus(id: String): Boolean =
        if (id.startsWith("content://")) {
            activity.contentResolver.delete(Uri.parse(id), null, null) > 0
        } else {
            File(id).delete()
        }
}
