package com.nds.nds_ble_app

import android.annotation.SuppressLint
import android.bluetooth.*
import android.content.Context
import android.os.Handler
import android.os.HandlerThread
import android.os.Looper
import android.util.Log
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.util.UUID
import java.util.concurrent.ConcurrentHashMap
import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit
import java.util.concurrent.atomic.AtomicInteger
import java.util.concurrent.atomic.AtomicReference

@SuppressLint("MissingPermission")
object OtaPlugin {

    private const val TAG = "OtaPlugin"
    private val sessions = ConcurrentHashMap<String, OtaSession>()

    @Synchronized
    fun registerDevice(engine: FlutterEngine, context: Context, mac: String) {
        if (sessions.containsKey(mac)) {
            Log.d(TAG, "Session already exists for $mac")
            return
        }
        sessions[mac] = OtaSession(mac, context, engine)
        Log.d(TAG, "Registered OTA session for $mac")
    }

    @Synchronized
    fun disposeAll() {
        sessions.values.forEach { it.dispose() }
        sessions.clear()
    }

    fun removeSession(mac: String) {
        sessions.remove(mac)
    }
}

@SuppressLint("MissingPermission")
class OtaSession(
    private val mac: String,
    private val context: Context,
    engine: FlutterEngine,
) {
    private val TAG = "OtaSession[$mac]"
    private val TIMEOUT_MS = 30_000L

    private val thread = HandlerThread("ota-$mac").also { it.start() }
    private val handler = Handler(thread.looper)
    private val mainHandler = Handler(Looper.getMainLooper())

    private val channel = MethodChannel(engine.dartExecutor.binaryMessenger, "ble_ota/$mac")

    private var gatt: BluetoothGatt? = null
    private var targetChar: BluetoothGattCharacteristic? = null

    private val connectLatch  = AtomicReference<CountDownLatch?>(null)
    private val connectStatus = AtomicInteger(BluetoothGatt.GATT_SUCCESS)

    private val mtuLatch = AtomicReference<CountDownLatch?>(null)

    private val writeLatch  = AtomicReference<CountDownLatch?>(null)
    private val writeStatus = AtomicInteger(BluetoothGatt.GATT_SUCCESS)

    private val readLatch  = AtomicReference<CountDownLatch?>(null)
    private val readStatus = AtomicInteger(BluetoothGatt.GATT_SUCCESS)
    private val readResult = AtomicReference<ByteArray?>(null)

    private val gattCallback = object : BluetoothGattCallback() {
        override fun onConnectionStateChange(g: BluetoothGatt, status: Int, newState: Int) {
            Log.d(TAG, "onConnectionStateChange status=$status newState=$newState")
            if (newState == BluetoothProfile.STATE_CONNECTED) {
                g.discoverServices()
            } else {
                connectStatus.set(if (status != BluetoothGatt.GATT_SUCCESS) status else 133)
                connectLatch.get()?.countDown()
                writeStatus.set(133); writeLatch.get()?.countDown()
                readStatus.set(133);  readLatch.get()?.countDown()
            }
        }

        override fun onServicesDiscovered(g: BluetoothGatt, status: Int) {
            Log.d(TAG, "onServicesDiscovered status=$status")
            connectStatus.set(status)
            connectLatch.get()?.countDown()
        }

        override fun onMtuChanged(g: BluetoothGatt, mtu: Int, status: Int) {
            Log.d(TAG, "onMtuChanged mtu=$mtu status=$status")
            mtuLatch.get()?.countDown()
        }

        override fun onCharacteristicWrite(
            g: BluetoothGatt, char: BluetoothGattCharacteristic, status: Int
        ) {
            Log.d(TAG, "onCharacteristicWrite status=$status")
            writeStatus.set(status)
            writeLatch.get()?.countDown()
        }

        override fun onCharacteristicRead(
            g: BluetoothGatt, char: BluetoothGattCharacteristic, status: Int
        ) {
            Log.d(TAG, "onCharacteristicRead status=$status len=${char.value?.size}")
            readStatus.set(status)
            readResult.set(char.value)
            readLatch.get()?.countDown()
        }
    }

    init {
        channel.setMethodCallHandler { call, result ->
            handler.post {
                try {
                    when (call.method) {
                        "connect" -> handleConnect(
                            call.argument<String>("service")!!,
                            call.argument<String>("char")!!,
                            result,
                        )
                        "write" -> handleWrite(
                            (call.argument<List<Int>>("payload")!!).map { it.toByte() }.toByteArray(),
                            withResponse = true, result,
                        )
                        "writeNoRsp" -> handleWrite(
                            (call.argument<List<Int>>("payload")!!).map { it.toByte() }.toByteArray(),
                            withResponse = false, result,
                        )
                        "writeBlock" -> {
                            val raw = call.argument<Any>("blockData")!!
                            val blockBytes: ByteArray = when (raw) {
                                is ByteArray -> raw
                                is List<*>   -> (raw as List<Int>).map { it.toByte() }.toByteArray()
                                else         -> (raw as ByteArray)
                            }
                            handleWriteBlock(
                                blockIndex   = call.argument<Int>("blockIndex")!!,
                                chunkCount   = call.argument<Int>("chunkCount")!!,
                                chunkPayload = call.argument<Int>("chunkPayload")!!,
                                blockData    = blockBytes,
                                result,
                            )
                        }
                        "read" -> handleRead(result)
                        "disconnect" -> {
                            mainHandler.post { result.success(null) }
                            OtaPlugin.removeSession(mac)
                            dispose()
                        }
                        else -> mainHandler.post { result.notImplemented() }
                    }
                } catch (e: Exception) {
                    Log.e(TAG, "Channel error: ${e.message}", e)
                    mainHandler.post { result.error("EXCEPTION", e.message, null) }
                }
            }
        }
    }

    private fun handleConnect(serviceUuid: String, charUuid: String, result: MethodChannel.Result) {
        val adapter = (context.getSystemService(Context.BLUETOOTH_SERVICE) as BluetoothManager).adapter
        val device  = adapter.getRemoteDevice(mac)

        var lastStatus = 133
        for (attempt in 1..3) {
            Log.d(TAG, "Connect attempt $attempt for $mac")
            val latch = CountDownLatch(1)
            connectStatus.set(BluetoothGatt.GATT_SUCCESS)
            connectLatch.set(latch)
            gatt = device.connectGatt(context, false, gattCallback, BluetoothDevice.TRANSPORT_LE)
            val ok = latch.await(TIMEOUT_MS, TimeUnit.MILLISECONDS)
            lastStatus = connectStatus.get()
            connectLatch.set(null)
            if (ok && lastStatus == BluetoothGatt.GATT_SUCCESS) break
            Log.w(TAG, "Connect attempt $attempt failed: ok=$ok status=$lastStatus")
            gatt?.close(); gatt = null
            if (attempt < 3) Thread.sleep(1000)
        }

        if (gatt == null || lastStatus != BluetoothGatt.GATT_SUCCESS) {
            mainHandler.post { result.error("CONNECT_FAILED", "GATT failed status=$lastStatus after 3 attempts", null) }
            return
        }

        gatt!!.requestConnectionPriority(BluetoothGatt.CONNECTION_PRIORITY_HIGH)

        val mLatch = CountDownLatch(1)
        mtuLatch.set(mLatch)
        gatt!!.requestMtu(517)
        mLatch.await(3000, TimeUnit.MILLISECONDS)
        mtuLatch.set(null)

        val char = gatt!!.getService(UUID.fromString(serviceUuid))
            ?.getCharacteristic(UUID.fromString(charUuid))
        if (char == null) {
            mainHandler.post { result.error("NO_CHAR", "Characteristic $charUuid not found", null) }
            return
        }
        targetChar = char
        Log.d(TAG, "Connected + characteristic ready")
        mainHandler.post { result.success(null) }
    }

    private fun handleWrite(payload: ByteArray, withResponse: Boolean, result: MethodChannel.Result) {
        val char = targetChar ?: run {
            mainHandler.post { result.error("NOT_CONNECTED", "Call connect first", null) }; return
        }
        val g = gatt ?: run {
            mainHandler.post { result.error("NOT_CONNECTED", "Call connect first", null) }; return
        }

        char.value = payload
        char.writeType = if (withResponse) BluetoothGattCharacteristic.WRITE_TYPE_DEFAULT
                         else BluetoothGattCharacteristic.WRITE_TYPE_NO_RESPONSE

        val latch = CountDownLatch(1)
        writeStatus.set(BluetoothGatt.GATT_SUCCESS)
        writeLatch.set(latch)

        if (!g.writeCharacteristic(char)) {
            writeLatch.set(null)
            mainHandler.post { result.error("WRITE_FAILED", "writeCharacteristic returned false", null) }
            return
        }

        val acked  = latch.await(TIMEOUT_MS, TimeUnit.MILLISECONDS)
        val status = writeStatus.get()
        writeLatch.set(null)

        if (withResponse && (!acked || status != BluetoothGatt.GATT_SUCCESS)) {
            mainHandler.post { result.error("WRITE_TIMEOUT", "Write not ACK'd status=$status", null) }
            return
        }
        mainHandler.post { result.success(null) }
    }

    private fun handleWriteBlock(
        blockIndex: Int, chunkCount: Int, chunkPayload: Int,
        blockData: ByteArray, result: MethodChannel.Result
    ) {
        val char = targetChar ?: run {
            mainHandler.post { result.error("NOT_CONNECTED", "Call connect first", null) }; return
        }
        val g = gatt ?: run {
            mainHandler.post { result.error("NOT_CONNECTED", "Call connect first", null) }; return
        }

        fun u16le(v: Int) = byteArrayOf((v and 0xFF).toByte(), ((v shr 8) and 0xFF).toByte())
        fun u32le(v: Int) = byteArrayOf((v and 0xFF).toByte(), ((v shr 8) and 0xFF).toByte(),
            ((v shr 16) and 0xFF).toByte(), ((v shr 24) and 0xFF).toByte())

        fun writeRaw(payload: ByteArray, withRsp: Boolean): Boolean {
            char.value = payload
            char.writeType = if (withRsp) BluetoothGattCharacteristic.WRITE_TYPE_DEFAULT
                             else BluetoothGattCharacteristic.WRITE_TYPE_NO_RESPONSE
            val latch = CountDownLatch(1)
            writeStatus.set(BluetoothGatt.GATT_SUCCESS)
            writeLatch.set(latch)
            if (!g.writeCharacteristic(char)) {
                writeLatch.set(null)
                return false
            }
            val ok = latch.await(TIMEOUT_MS, TimeUnit.MILLISECONDS)
            val st = writeStatus.get()
            writeLatch.set(null)
            return ok && st == BluetoothGatt.GATT_SUCCESS
        }

        fun readRaw(): ByteArray? {
            val latch = CountDownLatch(1)
            readStatus.set(BluetoothGatt.GATT_SUCCESS)
            readResult.set(null)
            readLatch.set(latch)
            if (!g.readCharacteristic(char)) { readLatch.set(null); return null }
            latch.await(TIMEOUT_MS, TimeUnit.MILLISECONDS)
            readLatch.set(null)
            return if (readStatus.get() == BluetoothGatt.GATT_SUCCESS) readResult.get() else null
        }

        val blockSize = blockData.size

        if (!writeRaw(byteArrayOf(0x04) + u32le(blockIndex) + u16le(chunkCount) + u16le(chunkPayload), true)) {
            mainHandler.post { result.error("WRITE_FAILED", "BLOCK_INFO failed blk=$blockIndex", null) }; return
        }

        for (ci in 0 until chunkCount) {
            val cOffset = ci * chunkPayload
            val cEnd    = minOf(cOffset + chunkPayload, blockSize)
            val cData   = blockData.copyOfRange(cOffset, cEnd)
            if (!writeRaw(byteArrayOf(0x05) + u16le(ci) + u16le(cData.size) + cData, false)) {
                mainHandler.post { result.error("WRITE_FAILED", "Chunk $ci failed blk=$blockIndex", null) }; return
            }
        }

        Thread.sleep(100)
        if (!writeRaw(byteArrayOf(0x06), true)) {
            mainHandler.post { result.error("WRITE_FAILED", "BLOCK_CHECK failed blk=$blockIndex", null) }; return
        }
        Thread.sleep(100)

        val bitmap = readRaw()
        if (bitmap == null) {
            mainHandler.post { result.error("READ_FAILED", "Bitmap read failed blk=$blockIndex", null) }; return
        }

        for (ci in 0 until chunkCount) {
            if (1 + ci >= bitmap.size || bitmap[1 + ci] != 0xFF.toByte()) {
                val cOffset = ci * chunkPayload
                val cEnd    = minOf(cOffset + chunkPayload, blockSize)
                val cData   = blockData.copyOfRange(cOffset, cEnd)
                writeRaw(byteArrayOf(0x08) + u16le(ci) + u16le(cData.size) + cData, false)
            }
        }

        if (!writeRaw(byteArrayOf(0x07), true)) {
            mainHandler.post { result.error("WRITE_FAILED", "BLOCK_COMPLETE failed blk=$blockIndex", null) }; return
        }

        mainHandler.post { result.success(null) }
    }

    private fun handleRead(result: MethodChannel.Result) {
        val char = targetChar ?: run {
            mainHandler.post { result.error("NOT_CONNECTED", "Call connect first", null) }; return
        }
        val g = gatt ?: run {
            mainHandler.post { result.error("NOT_CONNECTED", "Call connect first", null) }; return
        }

        val latch = CountDownLatch(1)
        readStatus.set(BluetoothGatt.GATT_SUCCESS)
        readResult.set(null)
        readLatch.set(latch)

        if (!g.readCharacteristic(char)) {
            readLatch.set(null)
            mainHandler.post { result.error("READ_FAILED", "readCharacteristic returned false", null) }
            return
        }

        val done   = latch.await(TIMEOUT_MS, TimeUnit.MILLISECONDS)
        val status = readStatus.get()
        val bytes  = readResult.get()
        readLatch.set(null)

        if (!done || status != BluetoothGatt.GATT_SUCCESS) {
            mainHandler.post { result.error("READ_TIMEOUT", "Read timed out status=$status", null) }
            return
        }
        mainHandler.post { result.success(bytes?.map { it.toInt() and 0xFF } ?: emptyList<Int>()) }
    }

    fun dispose() {
        channel.setMethodCallHandler(null)
        gatt?.close()
        gatt = null
        thread.quitSafely()
        Log.d(TAG, "Disposed")
    }
}
