package com.nds.nds_ble_app

import android.content.Context
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    private val CONTROL_CHANNEL = "ble_ota_control"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // Control channel: Dart calls registerDevice(mac) / disposeAll()
        // before starting OTA to spin up per-device channels + threads.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CONTROL_CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "registerDevice" -> {
                        val mac = call.argument<String>("mac")!!
                        OtaPlugin.registerDevice(flutterEngine, applicationContext, mac)
                        result.success(null)
                    }
                    "disposeAll" -> {
                        OtaPlugin.disposeAll()
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    override fun onDestroy() {
        OtaPlugin.disposeAll()
        super.onDestroy()
    }
}
