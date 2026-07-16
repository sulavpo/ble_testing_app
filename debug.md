W/OnBackInvokedCallback(24402): OnBackInvokedCallback is not enabled for the application.
W/OnBackInvokedCallback(24402): Set 'android:enableOnBackInvokedCallback="true"' in the application manifest.
I/BluetoothAdapter(24402): STATE_ON
D/BluetoothGatt(24402): connect() - device: 0C4EA0_6, auto: false
D/BluetoothGatt(24402): registerApp()
D/BluetoothGatt(24402): registerApp() - UUID=02dff80f-3a6e-4fb7-b13b-15b202a17d3d
D/BluetoothGatt(24402): onClientRegistered() - status=0 clientIf=5
D/BluetoothGatt(24402): onClientConnectionState() - status=0 clientIf=5 device=0C4EA0_6
I/flutter (24402): [BLE] Connected to 0C:4E:A0:69:0F:D6 — requesting high performance + MTU 512
D/BluetoothGatt(24402): requestConnectionPriority() - params: 1
D/BluetoothGatt(24402): onConnectionUpdated() - Device=0C4EA0_6 interval=6 latency=0 timeout=500 status=0
D/BluetoothGatt(24402): onConnectionUpdated() - Device=0C4EA0_6 interval=12 latency=0 timeout=500 status=0
D/BluetoothGatt(24402): configureMTU() - device: 0C4EA0_6 mtu: 512
I/flutter (24402): [BLE] Connection priority: highPerformance
D/BluetoothGatt(24402): onConfigureMTU() - Device=0C4EA0_6 mtu=512 status=0
I/flutter (24402): [BLE] MTU negotiated: 512 bytes
D/BluetoothGatt(24402): discoverServices() - device: 0C4EA0_6
D/BluetoothGatt(24402): onSearchComplete() = Device=0C4EA0_6 Status=0
I/flutter (24402): [BLE] Service: 00001801-0000-1000-8000-00805f9b34fb
I/flutter (24402): [BLE]   Char: 00002a05-0000-1000-8000-00805f9b34fb R:false W:false Wn:false N:false I:true
I/flutter (24402): [BLE] Service: 00001800-0000-1000-8000-00805f9b34fb
I/flutter (24402): [BLE]   Char: 00002a00-0000-1000-8000-00805f9b34fb R:true W:false Wn:false N:false I:false
I/flutter (24402): [BLE]   Char: 00002a01-0000-1000-8000-00805f9b34fb R:true W:false Wn:false N:false I:false
I/flutter (24402): [BLE]   Char: 00002aa6-0000-1000-8000-00805f9b34fb R:true W:false Wn:false N:false I:false
I/flutter (24402): [BLE] Service: efe3a80e-350e-099d-b34f-cf9b666ad12e
I/flutter (24402): [BLE]   Char: ea84f92e-3c46-f188-e642-68ccadd2df6b R:true W:true Wn:true N:false I:false
I/flutter (24402): [BLE] Service: f0e3a80e-350e-099d-b34f-cf9b666ad12e
I/flutter (24402): [BLE]   Char: f084f92e-3c46-f188-e642-68ccadd2df6b R:false W:true Wn:true N:false I:false
I/flutter (24402): [BLE]   Char: f184f92e-3c46-f188-e642-68ccadd2df6b R:false W:true Wn:true N:false I:false
I/flutter (24402): [BLE]   Char: f284f92e-3c46-f188-e642-68ccadd2df6b R:false W:true Wn:true N:false I:false
I/flutter (24402): [BLE]   Char: f384f92e-3c46-f188-e642-68ccadd2df6b R:false W:true Wn:true N:false I:false
I/flutter (24402): [OTA 13:58:39.938] ── Starting OTA ──────────────────────────────
I/flutter (24402): [LOG] [OTA] Starting OTA update...
I/flutter (24402): [OTA 13:58:39.957] Firmware: 1207136 bytes
I/flutter (24402): [LOG] [OTA] Firmware: 1207136 bytes
I/flutter (24402): [OTA 13:58:40.170] SHA-256: 174325f04eb39a5a864b63c439985e512eff4183b2ae95b19b68c9e548c8e516
I/flutter (24402): [OTA 13:58:40.170] >> CMD 0x01 (1 bytes)
I/flutter (24402): [OTA 13:58:40.205] << CMD 0x01 done
I/flutter (24402): [LOG] [OTA] BEGIN ok
I/flutter (24402): [OTA 13:58:40.206] >> CMD 0x02 (41 bytes)
I/flutter (24402): [OTA 13:58:40.255] << CMD 0x02 done
I/flutter (24402): [LOG] [OTA] METADATA ok
I/flutter (24402): [OTA 13:58:40.255] >> CMD 0x03 (11 bytes)
I/flutter (24402): [OTA 13:58:40.505] << CMD 0x03 done
I/flutter (24402): [LOG] [OTA] TNX_INFO ok — 148 blocks
I/flutter (24402): [OTA 13:58:40.506] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:58:40.554] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=0 chunks=17
I/flutter (24402): [OTA 13:58:40.555] Block 0/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:58:40.876] Block 0 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:58:40.979] Block 0 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:58:40.979] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:58:43.749] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:58:43.901] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:58:43.902] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:58:44.021] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 1/148 complete — 8192/1207136 bytes
I/flutter (24402): [OTA 13:58:44.022] Block 0 complete — 8192/1207136 bytes
I/flutter (24402): [OTA 13:58:44.023] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:58:44.141] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=1 chunks=17
I/flutter (24402): [OTA 13:58:44.142] Block 1/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:58:44.551] Block 1 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:58:44.653] Block 1 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:58:44.654] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:58:45.534] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:58:45.692] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:58:45.692] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:58:45.828] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 2/148 complete — 16384/1207136 bytes
I/flutter (24402): [OTA 13:58:45.830] Block 1 complete — 16384/1207136 bytes
I/flutter (24402): [OTA 13:58:45.830] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:58:45.940] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=2 chunks=17
I/flutter (24402): [OTA 13:58:45.940] Block 2/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:58:46.280] Block 2 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:58:46.382] Block 2 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:58:46.383] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:58:46.537] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:58:46.710] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:58:46.711] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:58:46.851] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 3/148 complete — 24576/1207136 bytes
I/flutter (24402): [OTA 13:58:46.852] Block 2 complete — 24576/1207136 bytes
I/flutter (24402): [OTA 13:58:46.852] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:58:46.957] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=3 chunks=17
I/flutter (24402): [OTA 13:58:46.957] Block 3/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:58:47.304] Block 3 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:58:47.410] Block 3 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:58:47.411] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:58:47.513] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:58:47.671] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:58:47.672] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:58:47.813] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 4/148 complete — 32768/1207136 bytes
I/flutter (24402): [OTA 13:58:47.814] Block 3 complete — 32768/1207136 bytes
I/flutter (24402): [OTA 13:58:47.815] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:58:47.934] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=4 chunks=17
I/flutter (24402): [OTA 13:58:47.935] Block 4/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:58:48.345] Block 4 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:58:48.455] Block 4 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:58:48.455] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:58:48.502] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:58:48.677] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:58:48.678] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:58:48.819] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 5/148 complete — 40960/1207136 bytes
I/flutter (24402): [OTA 13:58:48.821] Block 4 complete — 40960/1207136 bytes
I/flutter (24402): [OTA 13:58:48.821] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:58:48.953] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=5 chunks=17
I/flutter (24402): [OTA 13:58:48.954] Block 5/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:58:49.429] Block 5 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:58:49.531] Block 5 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:58:49.531] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:58:49.588] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:58:49.756] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:58:49.756] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:58:49.900] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 6/148 complete — 49152/1207136 bytes
I/flutter (24402): [OTA 13:58:49.902] Block 5 complete — 49152/1207136 bytes
I/flutter (24402): [OTA 13:58:49.903] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:58:50.019] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=6 chunks=17
I/flutter (24402): [OTA 13:58:50.020] Block 6/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:58:50.448] Block 6 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:58:50.550] Block 6 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:58:50.551] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:58:50.605] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:58:50.758] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:58:50.759] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:58:50.891] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 7/148 complete — 57344/1207136 bytes
I/flutter (24402): [OTA 13:58:50.893] Block 6 complete — 57344/1207136 bytes
I/flutter (24402): [OTA 13:58:50.893] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:58:50.974] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=7 chunks=17
I/flutter (24402): [OTA 13:58:50.975] Block 7/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:58:51.434] Block 7 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:58:51.537] Block 7 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:58:51.537] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:58:51.592] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:58:51.730] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:58:51.731] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:58:51.850] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 8/148 complete — 65536/1207136 bytes
I/flutter (24402): [OTA 13:58:51.851] Block 7 complete — 65536/1207136 bytes
I/flutter (24402): [OTA 13:58:51.852] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:58:51.969] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=8 chunks=17
I/flutter (24402): [OTA 13:58:51.971] Block 8/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:58:52.287] Block 8 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:58:52.388] Block 8 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:58:52.389] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:58:52.567] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:58:52.720] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:58:52.720] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:58:52.853] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 9/148 complete — 73728/1207136 bytes
I/flutter (24402): [OTA 13:58:52.854] Block 8 complete — 73728/1207136 bytes
I/flutter (24402): [OTA 13:58:52.854] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:58:52.934] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=9 chunks=17
I/flutter (24402): [OTA 13:58:52.935] Block 9/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:58:53.319] Block 9 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:58:53.421] Block 9 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:58:53.422] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:58:53.558] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:58:53.713] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:58:53.714] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:58:53.841] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 10/148 complete — 81920/1207136 bytes
I/flutter (24402): [OTA 13:58:53.842] Block 9 complete — 81920/1207136 bytes
I/flutter (24402): [OTA 13:58:53.843] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:58:53.963] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=10 chunks=17
I/flutter (24402): [OTA 13:58:53.963] Block 10/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:58:54.331] Block 10 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:58:54.436] Block 10 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:58:54.436] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:58:54.833] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:58:55.024] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:58:55.025] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:58:55.163] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 11/148 complete — 90112/1207136 bytes
I/flutter (24402): [OTA 13:58:55.165] Block 10 complete — 90112/1207136 bytes
I/flutter (24402): [OTA 13:58:55.165] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:58:55.271] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=11 chunks=17
I/flutter (24402): [OTA 13:58:55.272] Block 11/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:58:55.713] Block 11 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:58:55.814] Block 11 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:58:55.815] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:58:57.936] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:58:58.090] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:58:58.090] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:58:58.177] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 12/148 complete — 98304/1207136 bytes
I/flutter (24402): [OTA 13:58:58.178] Block 11 complete — 98304/1207136 bytes
I/flutter (24402): [OTA 13:58:58.179] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:58:58.267] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=12 chunks=17
I/flutter (24402): [OTA 13:58:58.268] Block 12/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:58:58.631] Block 12 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:58:58.733] Block 12 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:58:58.734] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:59:01.268] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:59:01.455] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:59:01.456] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:59:01.600] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 13/148 complete — 106496/1207136 bytes
I/flutter (24402): [OTA 13:59:01.601] Block 12 complete — 106496/1207136 bytes
I/flutter (24402): [OTA 13:59:01.601] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:59:01.675] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=13 chunks=17
I/flutter (24402): [OTA 13:59:01.675] Block 13/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:59:02.094] Block 13 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:59:02.197] Block 13 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:59:02.198] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:59:04.763] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:59:04.919] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:59:04.920] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:59:05.047] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 14/148 complete — 114688/1207136 bytes
I/flutter (24402): [OTA 13:59:05.049] Block 13 complete — 114688/1207136 bytes
I/flutter (24402): [OTA 13:59:05.049] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:59:05.171] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=14 chunks=17
I/flutter (24402): [OTA 13:59:05.172] Block 14/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:59:05.516] Block 14 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:59:05.620] Block 14 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:59:05.621] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:59:08.516] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:59:08.664] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:59:08.665] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:59:08.784] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 15/148 complete — 122880/1207136 bytes
I/flutter (24402): [OTA 13:59:08.786] Block 14 complete — 122880/1207136 bytes
I/flutter (24402): [OTA 13:59:08.786] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:59:08.904] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=15 chunks=17
I/flutter (24402): [OTA 13:59:08.906] Block 15/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:59:09.226] Block 15 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:59:09.328] Block 15 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:59:09.328] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:59:11.982] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:59:12.150] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:59:12.151] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:59:12.307] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 16/148 complete — 131072/1207136 bytes
I/flutter (24402): [OTA 13:59:12.309] Block 15 complete — 131072/1207136 bytes
I/flutter (24402): [OTA 13:59:12.309] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:59:12.432] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=16 chunks=17
I/flutter (24402): [OTA 13:59:12.434] Block 16/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:59:12.881] Block 16 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:59:12.984] Block 16 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:59:12.984] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:59:15.700] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:59:15.852] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:59:15.853] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:59:15.999] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 17/148 complete — 139264/1207136 bytes
I/flutter (24402): [OTA 13:59:16.001] Block 16 complete — 139264/1207136 bytes
I/flutter (24402): [OTA 13:59:16.002] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:59:16.118] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=17 chunks=17
I/flutter (24402): [OTA 13:59:16.119] Block 17/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:59:16.460] Block 17 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:59:16.562] Block 17 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:59:16.563] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:59:19.434] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:59:19.587] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:59:19.587] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:59:19.723] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 18/148 complete — 147456/1207136 bytes
I/flutter (24402): [OTA 13:59:19.724] Block 17 complete — 147456/1207136 bytes
I/flutter (24402): [OTA 13:59:19.725] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:59:19.854] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=18 chunks=17
I/flutter (24402): [OTA 13:59:19.856] Block 18/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:59:20.293] Block 18 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:59:20.396] Block 18 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:59:20.397] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:59:23.382] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:59:23.579] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:59:23.580] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:59:23.725] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 19/148 complete — 155648/1207136 bytes
I/flutter (24402): [OTA 13:59:23.727] Block 18 complete — 155648/1207136 bytes
I/flutter (24402): [OTA 13:59:23.728] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:59:23.880] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=19 chunks=17
I/flutter (24402): [OTA 13:59:23.882] Block 19/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:59:24.349] Block 19 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:59:24.452] Block 19 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:59:24.453] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:59:27.403] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:59:27.550] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:59:27.551] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:59:27.699] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 20/148 complete — 163840/1207136 bytes
I/flutter (24402): [OTA 13:59:27.700] Block 19 complete — 163840/1207136 bytes
I/flutter (24402): [OTA 13:59:27.701] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:59:27.773] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=20 chunks=17
I/flutter (24402): [OTA 13:59:27.773] Block 20/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:59:28.139] Block 20 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:59:28.243] Block 20 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:59:28.244] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:59:31.150] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:59:31.302] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:59:31.303] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:59:31.449] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 21/148 complete — 172032/1207136 bytes
I/flutter (24402): [OTA 13:59:31.450] Block 20 complete — 172032/1207136 bytes
I/flutter (24402): [OTA 13:59:31.451] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:59:31.549] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=21 chunks=17
I/flutter (24402): [OTA 13:59:31.550] Block 21/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:59:31.859] Block 21 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:59:31.963] Block 21 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:59:31.964] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:59:34.675] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:59:34.832] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:59:34.833] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:59:34.959] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 22/148 complete — 180224/1207136 bytes
I/flutter (24402): [OTA 13:59:34.960] Block 21 complete — 180224/1207136 bytes
I/flutter (24402): [OTA 13:59:34.961] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:59:35.095] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=22 chunks=17
I/flutter (24402): [OTA 13:59:35.096] Block 22/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:59:35.533] Block 22 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:59:35.635] Block 22 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:59:35.636] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:59:38.140] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:59:38.310] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:59:38.311] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:59:38.452] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 23/148 complete — 188416/1207136 bytes
I/flutter (24402): [OTA 13:59:38.454] Block 22 complete — 188416/1207136 bytes
I/flutter (24402): [OTA 13:59:38.454] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:59:38.571] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=23 chunks=17
I/flutter (24402): [OTA 13:59:38.572] Block 23/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:59:38.924] Block 23 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:59:39.026] Block 23 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:59:39.027] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:59:41.987] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:59:42.148] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:59:42.149] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:59:42.283] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 24/148 complete — 196608/1207136 bytes
I/flutter (24402): [OTA 13:59:42.284] Block 23 complete — 196608/1207136 bytes
I/flutter (24402): [OTA 13:59:42.284] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:59:42.358] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=24 chunks=17
I/flutter (24402): [OTA 13:59:42.358] Block 24/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:59:42.676] Block 24 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:59:42.779] Block 24 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:59:42.779] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:59:45.490] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:59:45.659] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:59:45.660] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:59:45.801] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 25/148 complete — 204800/1207136 bytes
I/flutter (24402): [OTA 13:59:45.802] Block 24 complete — 204800/1207136 bytes
I/flutter (24402): [OTA 13:59:45.803] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:59:45.924] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=25 chunks=17
I/flutter (24402): [OTA 13:59:45.925] Block 25/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:59:46.375] Block 25 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:59:46.477] Block 25 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:59:46.477] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:59:48.111] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:59:48.248] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:59:48.248] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:59:48.337] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 26/148 complete — 212992/1207136 bytes
I/flutter (24402): [OTA 13:59:48.338] Block 25 complete — 212992/1207136 bytes
I/flutter (24402): [OTA 13:59:48.338] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:59:48.426] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=26 chunks=17
I/flutter (24402): [OTA 13:59:48.427] Block 26/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:59:48.752] Block 26 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:59:48.853] Block 26 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:59:48.854] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:59:48.967] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:59:49.124] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:59:49.125] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:59:49.265] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 27/148 complete — 221184/1207136 bytes
I/flutter (24402): [OTA 13:59:49.265] Block 26 complete — 221184/1207136 bytes
I/flutter (24402): [OTA 13:59:49.266] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:59:49.373] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=27 chunks=17
I/flutter (24402): [OTA 13:59:49.374] Block 27/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:59:49.751] Block 27 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:59:49.853] Block 27 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:59:49.854] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:59:49.962] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:59:50.113] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:59:50.114] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:59:50.241] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 28/148 complete — 229376/1207136 bytes
I/flutter (24402): [OTA 13:59:50.242] Block 27 complete — 229376/1207136 bytes
I/flutter (24402): [OTA 13:59:50.243] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:59:50.362] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=28 chunks=17
I/flutter (24402): [OTA 13:59:50.363] Block 28/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:59:50.721] Block 28 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:59:50.824] Block 28 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:59:50.825] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:59:50.918] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:59:51.085] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:59:51.086] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:59:51.220] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 29/148 complete — 237568/1207136 bytes
I/flutter (24402): [OTA 13:59:51.221] Block 28 complete — 237568/1207136 bytes
I/flutter (24402): [OTA 13:59:51.221] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:59:51.339] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=29 chunks=17
I/flutter (24402): [OTA 13:59:51.340] Block 29/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:59:51.760] Block 29 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:59:51.868] Block 29 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:59:51.869] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:59:51.938] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:59:52.091] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:59:52.092] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:59:52.222] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 30/148 complete — 245760/1207136 bytes
I/flutter (24402): [OTA 13:59:52.223] Block 29 complete — 245760/1207136 bytes
I/flutter (24402): [OTA 13:59:52.224] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:59:52.302] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=30 chunks=17
I/flutter (24402): [OTA 13:59:52.303] Block 30/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:59:52.720] Block 30 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:59:52.821] Block 30 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:59:52.822] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:59:52.867] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:59:53.026] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:59:53.027] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:59:53.154] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 31/148 complete — 253952/1207136 bytes
I/flutter (24402): [OTA 13:59:53.155] Block 30 complete — 253952/1207136 bytes
I/flutter (24402): [OTA 13:59:53.156] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:59:53.276] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=31 chunks=17
I/flutter (24402): [OTA 13:59:53.277] Block 31/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:59:53.716] Block 31 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:59:53.818] Block 31 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:59:53.819] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:59:53.932] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:59:54.086] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:59:54.087] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:59:54.232] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 32/148 complete — 262144/1207136 bytes
I/flutter (24402): [OTA 13:59:54.233] Block 31 complete — 262144/1207136 bytes
I/flutter (24402): [OTA 13:59:54.234] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:59:54.352] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=32 chunks=17
I/flutter (24402): [OTA 13:59:54.353] Block 32/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:59:54.649] Block 32 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:59:54.751] Block 32 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:59:54.752] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:59:54.939] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:59:55.090] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:59:55.091] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:59:55.224] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 33/148 complete — 270336/1207136 bytes
I/flutter (24402): [OTA 13:59:55.225] Block 32 complete — 270336/1207136 bytes
I/flutter (24402): [OTA 13:59:55.226] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:59:55.341] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=33 chunks=17
I/flutter (24402): [OTA 13:59:55.342] Block 33/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:59:55.715] Block 33 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:59:55.816] Block 33 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:59:55.817] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:59:55.946] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:59:56.096] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:59:56.097] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:59:56.244] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 34/148 complete — 278528/1207136 bytes
I/flutter (24402): [OTA 13:59:56.246] Block 33 complete — 278528/1207136 bytes
I/flutter (24402): [OTA 13:59:56.246] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:59:56.364] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=34 chunks=17
I/flutter (24402): [OTA 13:59:56.365] Block 34/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:59:56.737] Block 34 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:59:56.842] Block 34 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:59:56.843] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:59:56.903] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:59:57.060] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:59:57.061] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:59:57.175] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 35/148 complete — 286720/1207136 bytes
I/flutter (24402): [OTA 13:59:57.177] Block 34 complete — 286720/1207136 bytes
I/flutter (24402): [OTA 13:59:57.177] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:59:57.278] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=35 chunks=17
I/flutter (24402): [OTA 13:59:57.279] Block 35/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:59:57.717] Block 35 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:59:57.818] Block 35 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:59:57.819] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 13:59:58.150] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 13:59:58.303] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 13:59:58.304] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 13:59:58.419] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 36/148 complete — 294912/1207136 bytes
I/flutter (24402): [OTA 13:59:58.420] Block 35 complete — 294912/1207136 bytes
I/flutter (24402): [OTA 13:59:58.421] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 13:59:58.525] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=36 chunks=17
I/flutter (24402): [OTA 13:59:58.526] Block 36/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 13:59:58.929] Block 36 — chunks done, waiting flush...
I/flutter (24402): [OTA 13:59:59.031] Block 36 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 13:59:59.032] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:00:01.568] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:00:01.725] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:00:01.726] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:00:01.866] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 37/148 complete — 303104/1207136 bytes
I/flutter (24402): [OTA 14:00:01.868] Block 36 complete — 303104/1207136 bytes
I/flutter (24402): [OTA 14:00:01.869] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:00:01.987] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=37 chunks=17
I/flutter (24402): [OTA 14:00:01.988] Block 37/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:00:02.347] Block 37 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:00:02.449] Block 37 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:00:02.450] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:00:05.233] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:00:05.381] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:00:05.382] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:00:05.498] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 38/148 complete — 311296/1207136 bytes
I/flutter (24402): [OTA 14:00:05.500] Block 37 complete — 311296/1207136 bytes
I/flutter (24402): [OTA 14:00:05.501] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:00:05.631] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=38 chunks=17
I/flutter (24402): [OTA 14:00:05.631] Block 38/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:00:05.894] Block 38 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:00:05.996] Block 38 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:00:05.997] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:00:08.846] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:00:09.011] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:00:09.012] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:00:09.130] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 39/148 complete — 319488/1207136 bytes
I/flutter (24402): [OTA 14:00:09.132] Block 38 complete — 319488/1207136 bytes
I/flutter (24402): [OTA 14:00:09.133] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:00:09.247] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=39 chunks=17
I/flutter (24402): [OTA 14:00:09.248] Block 39/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:00:09.631] Block 39 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:00:09.732] Block 39 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:00:09.734] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:00:12.532] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:00:12.685] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:00:12.686] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:00:12.820] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 40/148 complete — 327680/1207136 bytes
I/flutter (24402): [OTA 14:00:12.821] Block 39 complete — 327680/1207136 bytes
I/flutter (24402): [OTA 14:00:12.822] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:00:12.940] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=40 chunks=17
I/flutter (24402): [OTA 14:00:12.941] Block 40/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:00:13.276] Block 40 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:00:13.378] Block 40 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:00:13.379] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:00:16.346] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:00:16.496] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:00:16.496] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:00:16.631] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 41/148 complete — 335872/1207136 bytes
I/flutter (24402): [OTA 14:00:16.632] Block 40 complete — 335872/1207136 bytes
I/flutter (24402): [OTA 14:00:16.632] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:00:16.704] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=41 chunks=17
I/flutter (24402): [OTA 14:00:16.705] Block 41/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:00:17.093] Block 41 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:00:17.195] Block 41 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:00:17.196] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:00:20.003] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:00:20.171] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:00:20.172] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:00:20.305] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 42/148 complete — 344064/1207136 bytes
I/flutter (24402): [OTA 14:00:20.306] Block 41 complete — 344064/1207136 bytes
I/flutter (24402): [OTA 14:00:20.307] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:00:20.421] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=42 chunks=17
I/flutter (24402): [OTA 14:00:20.422] Block 42/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:00:20.836] Block 42 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:00:20.941] Block 42 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:00:20.942] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:00:23.616] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:00:23.773] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:00:23.773] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:00:23.902] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 43/148 complete — 352256/1207136 bytes
I/flutter (24402): [OTA 14:00:23.904] Block 42 complete — 352256/1207136 bytes
I/flutter (24402): [OTA 14:00:23.904] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:00:24.009] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=43 chunks=17
I/flutter (24402): [OTA 14:00:24.010] Block 43/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:00:24.369] Block 43 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:00:24.474] Block 43 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:00:24.475] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:00:26.918] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:00:27.086] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:00:27.087] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:00:27.217] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 44/148 complete — 360448/1207136 bytes
I/flutter (24402): [OTA 14:00:27.219] Block 43 complete — 360448/1207136 bytes
I/flutter (24402): [OTA 14:00:27.220] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:00:27.338] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=44 chunks=17
I/flutter (24402): [OTA 14:00:27.339] Block 44/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:00:27.772] Block 44 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:00:27.877] Block 44 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:00:27.878] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:00:30.429] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:00:30.581] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:00:30.582] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:00:30.701] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 45/148 complete — 368640/1207136 bytes
I/flutter (24402): [OTA 14:00:30.702] Block 44 complete — 368640/1207136 bytes
I/flutter (24402): [OTA 14:00:30.702] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:00:30.767] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=45 chunks=17
I/flutter (24402): [OTA 14:00:30.767] Block 45/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:00:31.073] Block 45 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:00:31.178] Block 45 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:00:31.179] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:00:33.922] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:00:34.078] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:00:34.079] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:00:34.209] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 46/148 complete — 376832/1207136 bytes
I/flutter (24402): [OTA 14:00:34.211] Block 45 complete — 376832/1207136 bytes
I/flutter (24402): [OTA 14:00:34.212] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:00:34.330] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=46 chunks=17
I/flutter (24402): [OTA 14:00:34.332] Block 46/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:00:34.752] Block 46 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:00:34.857] Block 46 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:00:34.857] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:00:37.555] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:00:37.706] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:00:37.707] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:00:37.839] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 47/148 complete — 385024/1207136 bytes
I/flutter (24402): [OTA 14:00:37.840] Block 46 complete — 385024/1207136 bytes
I/flutter (24402): [OTA 14:00:37.841] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:00:37.913] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=47 chunks=17
I/flutter (24402): [OTA 14:00:37.914] Block 47/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:00:38.240] Block 47 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:00:38.341] Block 47 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:00:38.342] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:00:41.066] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:00:41.218] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:00:41.219] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:00:41.346] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 48/148 complete — 393216/1207136 bytes
I/flutter (24402): [OTA 14:00:41.347] Block 47 complete — 393216/1207136 bytes
I/flutter (24402): [OTA 14:00:41.348] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:00:41.452] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=48 chunks=17
I/flutter (24402): [OTA 14:00:41.453] Block 48/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:00:41.710] Block 48 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:00:41.811] Block 48 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:00:41.812] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:00:45.001] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:00:45.146] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:00:45.147] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:00:45.276] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 49/148 complete — 401408/1207136 bytes
I/flutter (24402): [OTA 14:00:45.278] Block 48 complete — 401408/1207136 bytes
I/flutter (24402): [OTA 14:00:45.278] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:00:45.386] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=49 chunks=17
I/flutter (24402): [OTA 14:00:45.387] Block 49/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:00:45.814] Block 49 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:00:45.918] Block 49 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:00:45.919] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:00:48.581] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:00:48.732] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:00:48.732] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:00:48.847] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 50/148 complete — 409600/1207136 bytes
I/flutter (24402): [OTA 14:00:48.848] Block 49 complete — 409600/1207136 bytes
I/flutter (24402): [OTA 14:00:48.848] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:00:48.937] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=50 chunks=17
I/flutter (24402): [OTA 14:00:48.938] Block 50/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:00:49.287] Block 50 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:00:49.388] Block 50 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:00:49.389] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:00:52.227] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:00:52.377] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:00:52.378] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:00:52.525] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 51/148 complete — 417792/1207136 bytes
I/flutter (24402): [OTA 14:00:52.526] Block 50 complete — 417792/1207136 bytes
I/flutter (24402): [OTA 14:00:52.526] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:00:52.627] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=51 chunks=17
I/flutter (24402): [OTA 14:00:52.629] Block 51/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:00:52.961] Block 51 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:00:53.067] Block 51 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:00:53.067] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:00:53.151] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:00:53.293] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:00:53.293] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:00:53.410] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 52/148 complete — 425984/1207136 bytes
I/flutter (24402): [OTA 14:00:53.411] Block 51 complete — 425984/1207136 bytes
I/flutter (24402): [OTA 14:00:53.412] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:00:53.471] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=52 chunks=17
I/flutter (24402): [OTA 14:00:53.471] Block 52/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:00:53.750] Block 52 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:00:53.852] Block 52 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:00:53.853] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:00:54.158] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:00:54.346] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:00:54.347] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:00:54.472] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 53/148 complete — 434176/1207136 bytes
I/flutter (24402): [OTA 14:00:54.473] Block 52 complete — 434176/1207136 bytes
I/flutter (24402): [OTA 14:00:54.474] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:00:54.534] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=53 chunks=17
I/flutter (24402): [OTA 14:00:54.535] Block 53/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:00:54.849] Block 53 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:00:54.950] Block 53 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:00:54.951] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:00:55.153] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:00:55.301] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:00:55.302] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:00:55.432] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 54/148 complete — 442368/1207136 bytes
I/flutter (24402): [OTA 14:00:55.434] Block 53 complete — 442368/1207136 bytes
I/flutter (24402): [OTA 14:00:55.434] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:00:55.558] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=54 chunks=17
I/flutter (24402): [OTA 14:00:55.560] Block 54/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:00:55.945] Block 54 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:00:56.047] Block 54 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:00:56.048] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:00:56.125] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:00:56.279] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:00:56.280] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:00:56.408] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 55/148 complete — 450560/1207136 bytes
I/flutter (24402): [OTA 14:00:56.410] Block 54 complete — 450560/1207136 bytes
I/flutter (24402): [OTA 14:00:56.411] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:00:56.527] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=55 chunks=17
I/flutter (24402): [OTA 14:00:56.529] Block 55/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:00:56.909] Block 55 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:00:57.011] Block 55 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:00:57.012] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:00:57.069] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:00:57.228] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:00:57.229] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:00:57.354] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 56/148 complete — 458752/1207136 bytes
I/flutter (24402): [OTA 14:00:57.356] Block 55 complete — 458752/1207136 bytes
I/flutter (24402): [OTA 14:00:57.356] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:00:57.425] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=56 chunks=17
I/flutter (24402): [OTA 14:00:57.426] Block 56/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:00:57.833] Block 56 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:00:57.936] Block 56 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:00:57.937] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:00:58.000] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:00:58.151] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:00:58.152] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:00:58.286] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 57/148 complete — 466944/1207136 bytes
I/flutter (24402): [OTA 14:00:58.288] Block 56 complete — 466944/1207136 bytes
I/flutter (24402): [OTA 14:00:58.289] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:00:58.406] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=57 chunks=17
I/flutter (24402): [OTA 14:00:58.407] Block 57/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:00:58.702] Block 57 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:00:58.804] Block 57 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:00:58.805] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:00:58.973] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:00:59.125] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:00:59.126] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:00:59.242] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 58/148 complete — 475136/1207136 bytes
I/flutter (24402): [OTA 14:00:59.243] Block 57 complete — 475136/1207136 bytes
I/flutter (24402): [OTA 14:00:59.243] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:00:59.352] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=58 chunks=17
I/flutter (24402): [OTA 14:00:59.352] Block 58/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:00:59.650] Block 58 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:00:59.752] Block 58 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:00:59.753] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:00:59.827] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:00:59.985] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:00:59.986] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:01:00.126] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 59/148 complete — 483328/1207136 bytes
I/flutter (24402): [OTA 14:01:00.127] Block 58 complete — 483328/1207136 bytes
I/flutter (24402): [OTA 14:01:00.128] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:01:00.235] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=59 chunks=17
I/flutter (24402): [OTA 14:01:00.236] Block 59/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:01:00.592] Block 59 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:01:00.693] Block 59 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:01:00.694] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:01:00.745] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:01:00.896] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:01:00.897] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:01:01.027] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 60/148 complete — 491520/1207136 bytes
I/flutter (24402): [OTA 14:01:01.029] Block 59 complete — 491520/1207136 bytes
I/flutter (24402): [OTA 14:01:01.029] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:01:01.146] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=60 chunks=17
I/flutter (24402): [OTA 14:01:01.147] Block 60/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:01:01.527] Block 60 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:01:01.632] Block 60 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:01:01.633] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:01:01.944] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:01:02.098] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:01:02.099] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:01:02.243] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 61/148 complete — 499712/1207136 bytes
I/flutter (24402): [OTA 14:01:02.244] Block 60 complete — 499712/1207136 bytes
I/flutter (24402): [OTA 14:01:02.245] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:01:02.378] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=61 chunks=17
I/flutter (24402): [OTA 14:01:02.380] Block 61/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:01:02.801] Block 61 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:01:02.905] Block 61 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:01:02.905] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:01:04.925] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:01:05.064] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:01:05.064] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:01:05.167] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 62/148 complete — 507904/1207136 bytes
I/flutter (24402): [OTA 14:01:05.168] Block 61 complete — 507904/1207136 bytes
I/flutter (24402): [OTA 14:01:05.169] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:01:05.227] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=62 chunks=17
I/flutter (24402): [OTA 14:01:05.227] Block 62/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:01:05.478] Block 62 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:01:05.580] Block 62 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:01:05.581] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:01:08.217] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:01:08.367] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:01:08.367] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:01:08.498] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 63/148 complete — 516096/1207136 bytes
I/flutter (24402): [OTA 14:01:08.500] Block 62 complete — 516096/1207136 bytes
I/flutter (24402): [OTA 14:01:08.500] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:01:08.619] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=63 chunks=17
I/flutter (24402): [OTA 14:01:08.621] Block 63/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:01:09.037] Block 63 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:01:09.139] Block 63 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:01:09.141] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:01:11.695] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:01:11.846] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:01:11.847] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:01:11.994] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 64/148 complete — 524288/1207136 bytes
I/flutter (24402): [OTA 14:01:11.996] Block 63 complete — 524288/1207136 bytes
I/flutter (24402): [OTA 14:01:11.997] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:01:12.114] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=64 chunks=17
I/flutter (24402): [OTA 14:01:12.115] Block 64/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:01:12.420] Block 64 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:01:12.527] Block 64 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:01:12.528] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:01:15.248] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:01:15.401] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:01:15.403] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:01:15.519] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 65/148 complete — 532480/1207136 bytes
I/flutter (24402): [OTA 14:01:15.520] Block 64 complete — 532480/1207136 bytes
I/flutter (24402): [OTA 14:01:15.521] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:01:15.624] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=65 chunks=17
I/flutter (24402): [OTA 14:01:15.625] Block 65/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:01:15.951] Block 65 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:01:16.053] Block 65 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:01:16.054] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:01:18.834] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:01:18.988] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:01:18.988] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:01:19.120] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 66/148 complete — 540672/1207136 bytes
I/flutter (24402): [OTA 14:01:19.121] Block 65 complete — 540672/1207136 bytes
I/flutter (24402): [OTA 14:01:19.122] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:01:19.191] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=66 chunks=17
I/flutter (24402): [OTA 14:01:19.192] Block 66/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:01:19.591] Block 66 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:01:19.694] Block 66 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:01:19.695] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:01:22.182] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:01:22.330] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:01:22.332] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:01:22.431] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 67/148 complete — 548864/1207136 bytes
I/flutter (24402): [OTA 14:01:22.432] Block 66 complete — 548864/1207136 bytes
I/flutter (24402): [OTA 14:01:22.432] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:01:22.489] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=67 chunks=17
I/flutter (24402): [OTA 14:01:22.490] Block 67/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:01:22.756] Block 67 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:01:22.858] Block 67 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:01:22.860] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:01:25.555] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:01:25.712] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:01:25.713] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:01:25.825] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 68/148 complete — 557056/1207136 bytes
I/flutter (24402): [OTA 14:01:25.826] Block 67 complete — 557056/1207136 bytes
I/flutter (24402): [OTA 14:01:25.827] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:01:25.895] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=68 chunks=17
I/flutter (24402): [OTA 14:01:25.895] Block 68/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:01:26.285] Block 68 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:01:26.390] Block 68 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:01:26.391] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:01:29.122] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:01:29.279] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:01:29.280] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:01:29.407] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 69/148 complete — 565248/1207136 bytes
I/flutter (24402): [OTA 14:01:29.408] Block 68 complete — 565248/1207136 bytes
I/flutter (24402): [OTA 14:01:29.409] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:01:29.513] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=69 chunks=17
I/flutter (24402): [OTA 14:01:29.514] Block 69/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:01:29.829] Block 69 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:01:29.935] Block 69 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:01:29.936] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:01:32.577] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:01:32.727] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:01:32.728] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:01:32.844] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 70/148 complete — 573440/1207136 bytes
I/flutter (24402): [OTA 14:01:32.845] Block 69 complete — 573440/1207136 bytes
I/flutter (24402): [OTA 14:01:32.846] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:01:32.965] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=70 chunks=17
I/flutter (24402): [OTA 14:01:32.967] Block 70/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:01:33.285] Block 70 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:01:33.386] Block 70 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:01:33.387] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:01:36.056] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:01:36.208] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:01:36.209] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:01:36.341] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 71/148 complete — 581632/1207136 bytes
I/flutter (24402): [OTA 14:01:36.342] Block 70 complete — 581632/1207136 bytes
I/flutter (24402): [OTA 14:01:36.343] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:01:36.410] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=71 chunks=17
I/flutter (24402): [OTA 14:01:36.411] Block 71/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:01:36.800] Block 71 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:01:36.905] Block 71 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:01:36.906] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:01:39.564] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:01:39.716] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:01:39.717] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:01:39.832] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 72/148 complete — 589824/1207136 bytes
I/flutter (24402): [OTA 14:01:39.833] Block 71 complete — 589824/1207136 bytes
I/flutter (24402): [OTA 14:01:39.834] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:01:39.937] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=72 chunks=17
I/flutter (24402): [OTA 14:01:39.938] Block 72/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:01:40.288] Block 72 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:01:40.390] Block 72 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:01:40.391] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:01:42.849] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:01:43.003] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:01:43.004] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:01:43.134] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 73/148 complete — 598016/1207136 bytes
I/flutter (24402): [OTA 14:01:43.135] Block 72 complete — 598016/1207136 bytes
I/flutter (24402): [OTA 14:01:43.136] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:01:43.205] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=73 chunks=17
I/flutter (24402): [OTA 14:01:43.206] Block 73/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:01:43.589] Block 73 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:01:43.691] Block 73 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:01:43.692] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:01:46.373] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:01:46.529] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:01:46.530] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:01:46.658] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 74/148 complete — 606208/1207136 bytes
I/flutter (24402): [OTA 14:01:46.659] Block 73 complete — 606208/1207136 bytes
I/flutter (24402): [OTA 14:01:46.660] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:01:46.777] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=74 chunks=17
I/flutter (24402): [OTA 14:01:46.778] Block 74/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:01:47.106] Block 74 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:01:47.210] Block 74 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:01:47.211] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:01:49.689] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:01:49.873] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:01:49.874] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:01:50.004] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 75/148 complete — 614400/1207136 bytes
I/flutter (24402): [OTA 14:01:50.006] Block 74 complete — 614400/1207136 bytes
I/flutter (24402): [OTA 14:01:50.006] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:01:50.073] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=75 chunks=17
I/flutter (24402): [OTA 14:01:50.074] Block 75/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:01:50.356] Block 75 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:01:50.457] Block 75 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:01:50.458] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:01:53.287] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:01:53.444] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:01:53.445] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:01:53.588] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 76/148 complete — 622592/1207136 bytes
I/flutter (24402): [OTA 14:01:53.591] Block 75 complete — 622592/1207136 bytes
I/flutter (24402): [OTA 14:01:53.602] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:01:53.726] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=76 chunks=17
I/flutter (24402): [OTA 14:01:53.728] Block 76/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:01:54.114] Block 76 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:01:54.216] Block 76 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:01:54.217] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:01:56.457] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:01:56.623] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:01:56.623] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:01:56.705] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 77/148 complete — 630784/1207136 bytes
I/flutter (24402): [OTA 14:01:56.706] Block 76 complete — 630784/1207136 bytes
I/flutter (24402): [OTA 14:01:56.706] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:01:56.747] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=77 chunks=17
I/flutter (24402): [OTA 14:01:56.747] Block 77/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:01:57.064] Block 77 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:01:57.170] Block 77 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:01:57.171] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:01:57.275] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:01:57.419] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:01:57.419] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:01:57.518] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 78/148 complete — 638976/1207136 bytes
I/flutter (24402): [OTA 14:01:57.519] Block 77 complete — 638976/1207136 bytes
I/flutter (24402): [OTA 14:01:57.519] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:01:57.608] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=78 chunks=17
I/flutter (24402): [OTA 14:01:57.609] Block 78/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:01:57.898] Block 78 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:01:58.003] Block 78 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:01:58.004] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:01:58.163] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:01:58.318] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:01:58.319] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:01:58.447] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 79/148 complete — 647168/1207136 bytes
I/flutter (24402): [OTA 14:01:58.449] Block 78 complete — 647168/1207136 bytes
I/flutter (24402): [OTA 14:01:58.449] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:01:58.554] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=79 chunks=17
I/flutter (24402): [OTA 14:01:58.555] Block 79/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:01:58.868] Block 79 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:01:58.970] Block 79 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:01:58.971] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:01:59.289] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:01:59.442] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:01:59.442] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:01:59.558] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 80/148 complete — 655360/1207136 bytes
I/flutter (24402): [OTA 14:01:59.560] Block 79 complete — 655360/1207136 bytes
I/flutter (24402): [OTA 14:01:59.561] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:01:59.664] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=80 chunks=17
I/flutter (24402): [OTA 14:01:59.665] Block 80/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:02:00.056] Block 80 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:02:00.162] Block 80 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:02:00.163] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:02:00.201] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:02:00.358] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:02:00.359] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:02:00.506] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 81/148 complete — 663552/1207136 bytes
I/flutter (24402): [OTA 14:02:00.507] Block 80 complete — 663552/1207136 bytes
I/flutter (24402): [OTA 14:02:00.508] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:02:00.575] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=81 chunks=17
I/flutter (24402): [OTA 14:02:00.575] Block 81/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:02:00.949] Block 81 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:02:01.051] Block 81 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:02:01.052] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:02:01.178] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:02:01.335] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:02:01.336] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:02:01.495] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 82/148 complete — 671744/1207136 bytes
I/flutter (24402): [OTA 14:02:01.497] Block 81 complete — 671744/1207136 bytes
I/flutter (24402): [OTA 14:02:01.498] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:02:01.643] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=82 chunks=17
I/flutter (24402): [OTA 14:02:01.645] Block 82/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:02:02.053] Block 82 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:02:02.158] Block 82 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:02:02.159] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:02:02.297] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:02:02.439] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:02:02.439] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:02:02.524] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 83/148 complete — 679936/1207136 bytes
I/flutter (24402): [OTA 14:02:02.525] Block 82 complete — 679936/1207136 bytes
I/flutter (24402): [OTA 14:02:02.525] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:02:02.569] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=83 chunks=17
I/flutter (24402): [OTA 14:02:02.570] Block 83/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:02:02.848] Block 83 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:02:02.950] Block 83 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:02:02.950] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:02:03.022] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:02:03.160] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:02:03.161] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:02:03.264] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 84/148 complete — 688128/1207136 bytes
I/flutter (24402): [OTA 14:02:03.265] Block 83 complete — 688128/1207136 bytes
I/flutter (24402): [OTA 14:02:03.265] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:02:03.319] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=84 chunks=17
I/flutter (24402): [OTA 14:02:03.320] Block 84/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:02:03.618] Block 84 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:02:03.720] Block 84 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:02:03.721] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:02:03.802] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:02:03.958] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:02:03.959] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:02:04.073] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 85/148 complete — 696320/1207136 bytes
I/flutter (24402): [OTA 14:02:04.074] Block 84 complete — 696320/1207136 bytes
I/flutter (24402): [OTA 14:02:04.074] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:02:04.134] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=85 chunks=17
I/flutter (24402): [OTA 14:02:04.135] Block 85/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:02:04.456] Block 85 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:02:04.561] Block 85 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:02:04.562] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:02:04.631] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:02:04.781] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:02:04.782] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:02:04.911] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 86/148 complete — 704512/1207136 bytes
I/flutter (24402): [OTA 14:02:04.913] Block 85 complete — 704512/1207136 bytes
I/flutter (24402): [OTA 14:02:04.913] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:02:05.017] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=86 chunks=17
I/flutter (24402): [OTA 14:02:05.018] Block 86/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:02:05.408] Block 86 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:02:05.515] Block 86 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:02:05.516] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:02:05.573] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:02:05.732] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:02:05.733] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:02:05.859] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 87/148 complete — 712704/1207136 bytes
I/flutter (24402): [OTA 14:02:05.860] Block 86 complete — 712704/1207136 bytes
I/flutter (24402): [OTA 14:02:05.861] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:02:05.925] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=87 chunks=17
I/flutter (24402): [OTA 14:02:05.926] Block 87/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:02:06.305] Block 87 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:02:06.408] Block 87 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:02:06.408] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:02:06.685] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:02:06.842] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:02:06.843] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:02:06.970] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 88/148 complete — 720896/1207136 bytes
I/flutter (24402): [OTA 14:02:06.972] Block 87 complete — 720896/1207136 bytes
I/flutter (24402): [OTA 14:02:06.973] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:02:07.089] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=88 chunks=17
I/flutter (24402): [OTA 14:02:07.090] Block 88/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:02:07.464] Block 88 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:02:07.566] Block 88 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:02:07.567] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:02:09.819] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:02:09.971] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:02:09.972] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:02:10.087] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 89/148 complete — 729088/1207136 bytes
I/flutter (24402): [OTA 14:02:10.088] Block 88 complete — 729088/1207136 bytes
I/flutter (24402): [OTA 14:02:10.089] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:02:10.192] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=89 chunks=17
I/flutter (24402): [OTA 14:02:10.193] Block 89/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:02:10.527] Block 89 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:02:10.628] Block 89 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:02:10.629] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:02:13.047] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:02:13.198] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:02:13.198] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:02:13.312] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 90/148 complete — 737280/1207136 bytes
I/flutter (24402): [OTA 14:02:13.313] Block 89 complete — 737280/1207136 bytes
I/flutter (24402): [OTA 14:02:13.314] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:02:13.418] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=90 chunks=17
I/flutter (24402): [OTA 14:02:13.419] Block 90/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:02:13.816] Block 90 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:02:13.918] Block 90 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:02:13.918] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:02:16.358] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:02:16.512] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:02:16.513] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:02:16.643] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 91/148 complete — 745472/1207136 bytes
I/flutter (24402): [OTA 14:02:16.645] Block 90 complete — 745472/1207136 bytes
I/flutter (24402): [OTA 14:02:16.645] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:02:16.766] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=91 chunks=17
I/flutter (24402): [OTA 14:02:16.768] Block 91/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:02:17.201] Block 91 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:02:17.302] Block 91 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:02:17.304] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:02:19.958] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:02:20.111] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:02:20.112] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:02:20.226] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 92/148 complete — 753664/1207136 bytes
I/flutter (24402): [OTA 14:02:20.228] Block 91 complete — 753664/1207136 bytes
I/flutter (24402): [OTA 14:02:20.228] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:02:20.317] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=92 chunks=17
I/flutter (24402): [OTA 14:02:20.317] Block 92/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:02:20.606] Block 92 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:02:20.709] Block 92 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:02:20.710] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:02:23.473] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:02:23.644] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:02:23.645] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:02:23.771] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 93/148 complete — 761856/1207136 bytes
I/flutter (24402): [OTA 14:02:23.773] Block 92 complete — 761856/1207136 bytes
I/flutter (24402): [OTA 14:02:23.773] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:02:23.891] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=93 chunks=17
I/flutter (24402): [OTA 14:02:23.892] Block 93/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:02:24.284] Block 93 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:02:24.391] Block 93 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:02:24.392] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:02:26.813] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:02:26.969] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:02:26.970] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:02:27.110] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 94/148 complete — 770048/1207136 bytes
I/flutter (24402): [OTA 14:02:27.111] Block 93 complete — 770048/1207136 bytes
I/flutter (24402): [OTA 14:02:27.112] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:02:27.232] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=94 chunks=17
I/flutter (24402): [OTA 14:02:27.233] Block 94/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:02:27.576] Block 94 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:02:27.681] Block 94 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:02:27.682] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:02:30.369] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:02:30.527] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:02:30.528] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:02:30.653] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 95/148 complete — 778240/1207136 bytes
I/flutter (24402): [OTA 14:02:30.655] Block 94 complete — 778240/1207136 bytes
I/flutter (24402): [OTA 14:02:30.655] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:02:30.762] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=95 chunks=17
I/flutter (24402): [OTA 14:02:30.763] Block 95/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:02:31.116] Block 95 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:02:31.219] Block 95 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:02:31.220] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:02:33.713] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:02:33.870] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:02:33.871] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:02:33.999] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 96/148 complete — 786432/1207136 bytes
I/flutter (24402): [OTA 14:02:34.001] Block 95 complete — 786432/1207136 bytes
I/flutter (24402): [OTA 14:02:34.001] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:02:34.119] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=96 chunks=17
I/flutter (24402): [OTA 14:02:34.120] Block 96/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:02:34.514] Block 96 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:02:34.617] Block 96 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:02:34.618] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:02:36.981] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:02:37.142] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:02:37.143] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:02:37.250] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 97/148 complete — 794624/1207136 bytes
I/flutter (24402): [OTA 14:02:37.250] Block 96 complete — 794624/1207136 bytes
I/flutter (24402): [OTA 14:02:37.251] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:02:37.325] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=97 chunks=17
I/flutter (24402): [OTA 14:02:37.326] Block 97/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:02:37.611] Block 97 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:02:37.713] Block 97 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:02:37.714] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:02:40.321] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:02:40.482] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:02:40.482] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:02:40.602] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 98/148 complete — 802816/1207136 bytes
I/flutter (24402): [OTA 14:02:40.604] Block 97 complete — 802816/1207136 bytes
I/flutter (24402): [OTA 14:02:40.604] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:02:40.672] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=98 chunks=17
I/flutter (24402): [OTA 14:02:40.673] Block 98/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:02:41.024] Block 98 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:02:41.125] Block 98 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:02:41.126] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:02:43.597] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:02:43.734] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:02:43.734] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:02:43.839] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 99/148 complete — 811008/1207136 bytes
I/flutter (24402): [OTA 14:02:43.840] Block 98 complete — 811008/1207136 bytes
I/flutter (24402): [OTA 14:02:43.841] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:02:43.910] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=99 chunks=17
I/flutter (24402): [OTA 14:02:43.911] Block 99/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:02:44.214] Block 99 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:02:44.315] Block 99 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:02:44.316] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:02:46.703] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:02:46.859] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:02:46.860] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:02:46.976] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 100/148 complete — 819200/1207136 bytes
I/flutter (24402): [OTA 14:02:46.977] Block 99 complete — 819200/1207136 bytes
I/flutter (24402): [OTA 14:02:46.978] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:02:47.097] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=100 chunks=17
I/flutter (24402): [OTA 14:02:47.098] Block 100/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:02:47.480] Block 100 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:02:47.584] Block 100 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:02:47.585] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:02:50.139] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:02:50.295] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:02:50.296] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:02:50.422] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 101/148 complete — 827392/1207136 bytes
I/flutter (24402): [OTA 14:02:50.424] Block 100 complete — 827392/1207136 bytes
I/flutter (24402): [OTA 14:02:50.424] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:02:50.527] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=101 chunks=17
I/flutter (24402): [OTA 14:02:50.528] Block 101/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:02:50.876] Block 101 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:02:50.978] Block 101 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:02:50.979] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:02:53.918] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:02:54.074] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:02:54.075] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:02:54.190] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 102/148 complete — 835584/1207136 bytes
I/flutter (24402): [OTA 14:02:54.191] Block 101 complete — 835584/1207136 bytes
I/flutter (24402): [OTA 14:02:54.192] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:02:54.259] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=102 chunks=17
I/flutter (24402): [OTA 14:02:54.259] Block 102/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:02:54.481] Block 102 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:02:54.582] Block 102 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:02:54.583] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:02:56.950] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:02:57.103] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:02:57.104] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:02:57.236] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 103/148 complete — 843776/1207136 bytes
I/flutter (24402): [OTA 14:02:57.238] Block 102 complete — 843776/1207136 bytes
I/flutter (24402): [OTA 14:02:57.238] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:02:57.299] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=103 chunks=17
I/flutter (24402): [OTA 14:02:57.300] Block 103/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:02:57.653] Block 103 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:02:57.757] Block 103 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:02:57.758] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:03:00.397] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:03:00.550] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:03:00.551] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:03:00.652] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 104/148 complete — 851968/1207136 bytes
I/flutter (24402): [OTA 14:03:00.652] Block 103 complete — 851968/1207136 bytes
I/flutter (24402): [OTA 14:03:00.653] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:03:00.712] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=104 chunks=17
I/flutter (24402): [OTA 14:03:00.713] Block 104/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:03:00.996] Block 104 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:03:01.098] Block 104 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:03:01.099] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:03:01.782] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:03:01.931] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:03:01.931] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:03:02.047] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 105/148 complete — 860160/1207136 bytes
I/flutter (24402): [OTA 14:03:02.049] Block 104 complete — 860160/1207136 bytes
I/flutter (24402): [OTA 14:03:02.049] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:03:02.124] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=105 chunks=17
I/flutter (24402): [OTA 14:03:02.125] Block 105/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:03:02.413] Block 105 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:03:02.515] Block 105 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:03:02.516] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:03:02.669] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:03:02.816] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:03:02.817] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:03:02.935] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 106/148 complete — 868352/1207136 bytes
I/flutter (24402): [OTA 14:03:02.936] Block 105 complete — 868352/1207136 bytes
I/flutter (24402): [OTA 14:03:02.937] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:03:03.056] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=106 chunks=17
I/flutter (24402): [OTA 14:03:03.057] Block 106/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:03:03.431] Block 106 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:03:03.533] Block 106 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:03:03.534] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:03:03.592] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:03:03.750] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:03:03.751] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:03:03.865] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 107/148 complete — 876544/1207136 bytes
I/flutter (24402): [OTA 14:03:03.866] Block 106 complete — 876544/1207136 bytes
I/flutter (24402): [OTA 14:03:03.866] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:03:03.931] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=107 chunks=17
I/flutter (24402): [OTA 14:03:03.931] Block 107/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:03:04.300] Block 107 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:03:04.407] Block 107 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:03:04.408] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:03:04.632] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:03:04.783] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:03:04.784] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:03:04.912] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 108/148 complete — 884736/1207136 bytes
I/flutter (24402): [OTA 14:03:04.913] Block 107 complete — 884736/1207136 bytes
I/flutter (24402): [OTA 14:03:04.914] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:03:05.019] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=108 chunks=17
I/flutter (24402): [OTA 14:03:05.020] Block 108/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:03:05.405] Block 108 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:03:05.507] Block 108 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:03:05.507] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:03:05.831] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:03:05.994] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:03:05.994] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:03:06.096] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 109/148 complete — 892928/1207136 bytes
I/flutter (24402): [OTA 14:03:06.097] Block 108 complete — 892928/1207136 bytes
I/flutter (24402): [OTA 14:03:06.097] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:03:06.215] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=109 chunks=17
I/flutter (24402): [OTA 14:03:06.216] Block 109/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:03:06.505] Block 109 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:03:06.606] Block 109 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:03:06.607] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:03:06.760] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:03:06.910] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:03:06.911] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:03:07.027] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 110/148 complete — 901120/1207136 bytes
I/flutter (24402): [OTA 14:03:07.028] Block 109 complete — 901120/1207136 bytes
I/flutter (24402): [OTA 14:03:07.028] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:03:07.121] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=110 chunks=17
I/flutter (24402): [OTA 14:03:07.122] Block 110/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:03:07.399] Block 110 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:03:07.501] Block 110 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:03:07.502] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:03:07.581] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:03:07.738] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:03:07.739] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:03:07.868] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 111/148 complete — 909312/1207136 bytes
I/flutter (24402): [OTA 14:03:07.869] Block 110 complete — 909312/1207136 bytes
I/flutter (24402): [OTA 14:03:07.870] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:03:07.986] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=111 chunks=17
I/flutter (24402): [OTA 14:03:07.987] Block 111/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:03:08.307] Block 111 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:03:08.409] Block 111 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:03:08.410] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:03:08.453] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:03:08.606] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:03:08.607] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:03:08.740] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 112/148 complete — 917504/1207136 bytes
I/flutter (24402): [OTA 14:03:08.741] Block 111 complete — 917504/1207136 bytes
I/flutter (24402): [OTA 14:03:08.741] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:03:08.812] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=112 chunks=17
I/flutter (24402): [OTA 14:03:08.813] Block 112/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:03:09.108] Block 112 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:03:09.210] Block 112 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:03:09.211] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:03:09.340] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:03:09.493] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:03:09.494] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:03:09.622] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 113/148 complete — 925696/1207136 bytes
I/flutter (24402): [OTA 14:03:09.623] Block 112 complete — 925696/1207136 bytes
I/flutter (24402): [OTA 14:03:09.624] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:03:09.731] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=113 chunks=17
I/flutter (24402): [OTA 14:03:09.732] Block 113/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:03:10.070] Block 113 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:03:10.172] Block 113 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:03:10.173] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:03:10.331] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:03:10.487] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:03:10.488] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:03:10.596] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 114/148 complete — 933888/1207136 bytes
I/flutter (24402): [OTA 14:03:10.598] Block 113 complete — 933888/1207136 bytes
I/flutter (24402): [OTA 14:03:10.599] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:03:10.706] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=114 chunks=17
I/flutter (24402): [OTA 14:03:10.707] Block 114/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:03:11.082] Block 114 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:03:11.184] Block 114 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:03:11.185] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:03:11.561] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:03:11.719] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:03:11.720] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:03:11.844] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 115/148 complete — 942080/1207136 bytes
I/flutter (24402): [OTA 14:03:11.845] Block 114 complete — 942080/1207136 bytes
I/flutter (24402): [OTA 14:03:11.846] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:03:11.906] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=115 chunks=17
I/flutter (24402): [OTA 14:03:11.907] Block 115/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:03:12.268] Block 115 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:03:12.369] Block 115 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:03:12.371] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:03:14.860] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:03:15.011] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:03:15.011] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:03:15.132] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 116/148 complete — 950272/1207136 bytes
I/flutter (24402): [OTA 14:03:15.133] Block 115 complete — 950272/1207136 bytes
I/flutter (24402): [OTA 14:03:15.134] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:03:15.237] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=116 chunks=17
I/flutter (24402): [OTA 14:03:15.238] Block 116/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:03:15.629] Block 116 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:03:15.732] Block 116 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:03:15.733] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:03:18.199] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:03:18.342] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:03:18.342] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:03:18.427] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 117/148 complete — 958464/1207136 bytes
I/flutter (24402): [OTA 14:03:18.428] Block 116 complete — 958464/1207136 bytes
I/flutter (24402): [OTA 14:03:18.428] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:03:18.474] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=117 chunks=17
I/flutter (24402): [OTA 14:03:18.475] Block 117/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:03:18.715] Block 117 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:03:18.817] Block 117 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:03:18.818] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:03:21.745] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:03:21.898] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:03:21.899] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:03:22.013] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 118/148 complete — 966656/1207136 bytes
I/flutter (24402): [OTA 14:03:22.015] Block 117 complete — 966656/1207136 bytes
I/flutter (24402): [OTA 14:03:22.016] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:03:22.134] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=118 chunks=17
I/flutter (24402): [OTA 14:03:22.135] Block 118/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:03:22.516] Block 118 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:03:22.618] Block 118 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:03:22.619] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:03:25.167] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:03:25.317] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:03:25.318] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:03:25.466] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 119/148 complete — 974848/1207136 bytes
I/flutter (24402): [OTA 14:03:25.467] Block 118 complete — 974848/1207136 bytes
I/flutter (24402): [OTA 14:03:25.468] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:03:25.582] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=119 chunks=17
I/flutter (24402): [OTA 14:03:25.584] Block 119/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:03:25.920] Block 119 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:03:26.022] Block 119 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:03:26.023] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:03:28.996] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:03:29.175] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:03:29.176] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:03:29.317] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 120/148 complete — 983040/1207136 bytes
I/flutter (24402): [OTA 14:03:29.319] Block 119 complete — 983040/1207136 bytes
I/flutter (24402): [OTA 14:03:29.320] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:03:29.424] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=120 chunks=17
I/flutter (24402): [OTA 14:03:29.426] Block 120/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:03:29.726] Block 120 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:03:29.829] Block 120 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:03:29.830] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:03:32.426] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:03:32.576] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:03:32.576] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:03:32.708] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 121/148 complete — 991232/1207136 bytes
I/flutter (24402): [OTA 14:03:32.709] Block 120 complete — 991232/1207136 bytes
I/flutter (24402): [OTA 14:03:32.710] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:03:32.812] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=121 chunks=17
I/flutter (24402): [OTA 14:03:32.813] Block 121/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:03:33.123] Block 121 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:03:33.225] Block 121 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:03:33.226] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:03:35.842] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:03:36.002] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:03:36.003] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:03:36.093] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 122/148 complete — 999424/1207136 bytes
I/flutter (24402): [OTA 14:03:36.094] Block 121 complete — 999424/1207136 bytes
I/flutter (24402): [OTA 14:03:36.094] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:03:36.159] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=122 chunks=17
I/flutter (24402): [OTA 14:03:36.160] Block 122/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:03:36.509] Block 122 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:03:36.610] Block 122 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:03:36.611] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:03:39.392] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:03:39.554] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:03:39.554] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:03:39.669] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 123/148 complete — 1007616/1207136 bytes
I/flutter (24402): [OTA 14:03:39.670] Block 122 complete — 1007616/1207136 bytes
I/flutter (24402): [OTA 14:03:39.671] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:03:39.788] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=123 chunks=17
I/flutter (24402): [OTA 14:03:39.789] Block 123/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:03:40.193] Block 123 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:03:40.295] Block 123 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:03:40.296] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:03:42.956] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:03:43.102] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:03:43.102] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:03:43.191] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 124/148 complete — 1015808/1207136 bytes
I/flutter (24402): [OTA 14:03:43.192] Block 123 complete — 1015808/1207136 bytes
I/flutter (24402): [OTA 14:03:43.192] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:03:43.313] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=124 chunks=17
I/flutter (24402): [OTA 14:03:43.314] Block 124/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:03:43.644] Block 124 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:03:43.750] Block 124 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:03:43.751] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:03:46.436] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:03:46.588] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:03:46.589] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:03:46.722] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 125/148 complete — 1024000/1207136 bytes
I/flutter (24402): [OTA 14:03:46.723] Block 124 complete — 1024000/1207136 bytes
I/flutter (24402): [OTA 14:03:46.724] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:03:46.822] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=125 chunks=17
I/flutter (24402): [OTA 14:03:46.823] Block 125/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:03:47.196] Block 125 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:03:47.299] Block 125 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:03:47.299] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:03:50.063] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:03:50.217] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:03:50.218] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:03:50.333] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 126/148 complete — 1032192/1207136 bytes
I/flutter (24402): [OTA 14:03:50.335] Block 125 complete — 1032192/1207136 bytes
I/flutter (24402): [OTA 14:03:50.336] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:03:50.411] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=126 chunks=17
I/flutter (24402): [OTA 14:03:50.412] Block 126/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:03:50.721] Block 126 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:03:50.823] Block 126 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:03:50.824] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:03:53.218] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:03:53.367] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:03:53.368] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:03:53.485] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 127/148 complete — 1040384/1207136 bytes
I/flutter (24402): [OTA 14:03:53.487] Block 126 complete — 1040384/1207136 bytes
I/flutter (24402): [OTA 14:03:53.488] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:03:53.590] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=127 chunks=17
I/flutter (24402): [OTA 14:03:53.591] Block 127/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:03:53.922] Block 127 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:03:54.024] Block 127 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:03:54.025] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:03:56.498] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:03:56.656] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:03:56.657] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:03:56.753] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 128/148 complete — 1048576/1207136 bytes
I/flutter (24402): [OTA 14:03:56.754] Block 127 complete — 1048576/1207136 bytes
I/flutter (24402): [OTA 14:03:56.754] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:03:56.844] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=128 chunks=17
I/flutter (24402): [OTA 14:03:56.845] Block 128/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:03:57.172] Block 128 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:03:57.274] Block 128 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:03:57.275] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:03:59.801] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:03:59.952] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:03:59.953] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:04:00.053] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 129/148 complete — 1056768/1207136 bytes
I/flutter (24402): [OTA 14:04:00.054] Block 128 complete — 1056768/1207136 bytes
I/flutter (24402): [OTA 14:04:00.054] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:04:00.111] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=129 chunks=17
I/flutter (24402): [OTA 14:04:00.112] Block 129/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:04:00.399] Block 129 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:04:00.500] Block 129 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:04:00.501] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:04:03.039] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:04:03.192] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:04:03.193] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:04:03.309] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 130/148 complete — 1064960/1207136 bytes
I/flutter (24402): [OTA 14:04:03.311] Block 129 complete — 1064960/1207136 bytes
I/flutter (24402): [OTA 14:04:03.311] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:04:03.379] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=130 chunks=17
I/flutter (24402): [OTA 14:04:03.379] Block 130/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:04:03.735] Block 130 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:04:03.842] Block 130 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:04:03.843] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:04:06.350] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:04:06.506] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:04:06.506] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:04:06.622] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 131/148 complete — 1073152/1207136 bytes
I/flutter (24402): [OTA 14:04:06.624] Block 130 complete — 1073152/1207136 bytes
I/flutter (24402): [OTA 14:04:06.624] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:04:06.694] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=131 chunks=17
I/flutter (24402): [OTA 14:04:06.694] Block 131/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:04:07.001] Block 131 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:04:07.103] Block 131 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:04:07.103] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:04:07.166] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:04:07.315] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:04:07.316] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:04:07.430] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 132/148 complete — 1081344/1207136 bytes
I/flutter (24402): [OTA 14:04:07.431] Block 131 complete — 1081344/1207136 bytes
I/flutter (24402): [OTA 14:04:07.432] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:04:07.494] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=132 chunks=17
I/flutter (24402): [OTA 14:04:07.494] Block 132/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:04:07.796] Block 132 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:04:07.898] Block 132 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:04:07.899] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:04:07.941] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:04:08.115] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:04:08.116] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:04:08.263] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 133/148 complete — 1089536/1207136 bytes
I/flutter (24402): [OTA 14:04:08.264] Block 132 complete — 1089536/1207136 bytes
I/flutter (24402): [OTA 14:04:08.265] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:04:08.377] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=133 chunks=17
I/flutter (24402): [OTA 14:04:08.378] Block 133/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:04:08.773] Block 133 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:04:08.876] Block 133 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:04:08.877] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:04:08.978] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:04:09.133] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:04:09.134] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:04:09.208] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 134/148 complete — 1097728/1207136 bytes
I/flutter (24402): [OTA 14:04:09.208] Block 133 complete — 1097728/1207136 bytes
I/flutter (24402): [OTA 14:04:09.209] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:04:09.309] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=134 chunks=17
I/flutter (24402): [OTA 14:04:09.310] Block 134/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:04:09.702] Block 134 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:04:09.803] Block 134 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:04:09.804] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:04:09.863] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:04:10.020] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:04:10.021] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:04:10.136] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 135/148 complete — 1105920/1207136 bytes
I/flutter (24402): [OTA 14:04:10.137] Block 134 complete — 1105920/1207136 bytes
I/flutter (24402): [OTA 14:04:10.138] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:04:10.200] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=135 chunks=17
I/flutter (24402): [OTA 14:04:10.201] Block 135/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:04:10.550] Block 135 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:04:10.655] Block 135 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:04:10.656] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:04:10.706] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:04:10.864] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:04:10.865] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:04:10.971] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 136/148 complete — 1114112/1207136 bytes
I/flutter (24402): [OTA 14:04:10.972] Block 135 complete — 1114112/1207136 bytes
I/flutter (24402): [OTA 14:04:10.973] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:04:11.080] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=136 chunks=17
I/flutter (24402): [OTA 14:04:11.080] Block 136/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:04:11.421] Block 136 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:04:11.522] Block 136 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:04:11.522] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:04:11.647] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:04:11.802] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:04:11.802] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:04:11.918] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 137/148 complete — 1122304/1207136 bytes
I/flutter (24402): [OTA 14:04:11.920] Block 136 complete — 1122304/1207136 bytes
I/flutter (24402): [OTA 14:04:11.920] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:04:11.980] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=137 chunks=17
I/flutter (24402): [OTA 14:04:11.981] Block 137/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:04:12.207] Block 137 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:04:12.308] Block 137 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:04:12.309] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:04:12.487] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:04:12.646] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:04:12.647] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:04:12.774] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 138/148 complete — 1130496/1207136 bytes
I/flutter (24402): [OTA 14:04:12.776] Block 137 complete — 1130496/1207136 bytes
I/flutter (24402): [OTA 14:04:12.777] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:04:12.877] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=138 chunks=17
I/flutter (24402): [OTA 14:04:12.878] Block 138/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:04:13.226] Block 138 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:04:13.327] Block 138 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:04:13.328] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:04:13.371] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:04:13.511] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:04:13.511] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:04:13.627] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 139/148 complete — 1138688/1207136 bytes
I/flutter (24402): [OTA 14:04:13.628] Block 138 complete — 1138688/1207136 bytes
I/flutter (24402): [OTA 14:04:13.688] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:04:13.781] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=139 chunks=17
I/flutter (24402): [OTA 14:04:13.782] Block 139/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:04:14.091] Block 139 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:04:14.192] Block 139 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:04:14.193] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:04:14.305] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:04:14.476] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:04:14.477] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:04:14.603] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 140/148 complete — 1146880/1207136 bytes
I/flutter (24402): [OTA 14:04:14.605] Block 139 complete — 1146880/1207136 bytes
I/flutter (24402): [OTA 14:04:14.606] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:04:14.712] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=140 chunks=17
I/flutter (24402): [OTA 14:04:14.713] Block 140/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:04:15.110] Block 140 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:04:15.212] Block 140 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:04:15.213] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:04:15.265] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:04:15.419] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:04:15.420] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:04:15.548] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 141/148 complete — 1155072/1207136 bytes
I/flutter (24402): [OTA 14:04:15.550] Block 140 complete — 1155072/1207136 bytes
I/flutter (24402): [OTA 14:04:15.550] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:04:15.655] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=141 chunks=17
I/flutter (24402): [OTA 14:04:15.656] Block 141/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:04:16.010] Block 141 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:04:16.111] Block 141 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:04:16.112] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:04:16.376] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:04:16.527] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:04:16.528] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:04:16.643] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 142/148 complete — 1163264/1207136 bytes
I/flutter (24402): [OTA 14:04:16.644] Block 141 complete — 1163264/1207136 bytes
I/flutter (24402): [OTA 14:04:16.645] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:04:16.754] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=142 chunks=17
I/flutter (24402): [OTA 14:04:16.755] Block 142/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:04:17.151] Block 142 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:04:17.253] Block 142 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:04:17.253] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:04:18.250] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:04:18.401] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:04:18.402] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:04:18.516] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 143/148 complete — 1171456/1207136 bytes
I/flutter (24402): [OTA 14:04:18.517] Block 142 complete — 1171456/1207136 bytes
I/flutter (24402): [OTA 14:04:18.518] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:04:18.624] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=143 chunks=17
I/flutter (24402): [OTA 14:04:18.625] Block 143/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:04:18.948] Block 143 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:04:19.053] Block 143 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:04:19.053] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:04:21.533] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:04:21.689] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:04:21.690] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:04:21.805] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 144/148 complete — 1179648/1207136 bytes
I/flutter (24402): [OTA 14:04:21.806] Block 143 complete — 1179648/1207136 bytes
I/flutter (24402): [OTA 14:04:21.807] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:04:21.871] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=144 chunks=17
I/flutter (24402): [OTA 14:04:21.872] Block 144/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:04:22.242] Block 144 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:04:22.347] Block 144 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:04:22.348] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:04:24.923] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:04:25.078] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:04:25.079] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:04:25.191] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 145/148 complete — 1187840/1207136 bytes
I/flutter (24402): [OTA 14:04:25.192] Block 144 complete — 1187840/1207136 bytes
I/flutter (24402): [OTA 14:04:25.192] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:04:25.282] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=145 chunks=17
I/flutter (24402): [OTA 14:04:25.283] Block 145/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:04:25.634] Block 145 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:04:25.737] Block 145 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:04:25.737] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:04:28.199] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:04:28.343] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:04:28.343] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:04:28.386] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 146/148 complete — 1196032/1207136 bytes
I/flutter (24402): [OTA 14:04:28.387] Block 145 complete — 1196032/1207136 bytes
I/flutter (24402): [OTA 14:04:28.387] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:04:28.432] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=146 chunks=17
I/flutter (24402): [OTA 14:04:28.432] Block 146/148 — 17 chunks — sending chunks...
I/flutter (24402): [OTA 14:04:28.701] Block 146 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:04:28.805] Block 146 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:04:28.806] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:04:31.538] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:04:31.695] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:04:31.696] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:04:31.809] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 147/148 complete — 1204224/1207136 bytes
I/flutter (24402): [OTA 14:04:31.810] Block 146 complete — 1204224/1207136 bytes
I/flutter (24402): [OTA 14:04:31.811] >> CMD 0x04 (9 bytes)
I/flutter (24402): [OTA 14:04:31.865] << CMD 0x04 done
I/flutter (24402): [LOG] [OTA] BLOCK_INFO blk=147 chunks=6
I/flutter (24402): [OTA 14:04:31.866] Block 147/148 — 6 chunks — sending chunks...
I/flutter (24402): [OTA 14:04:32.013] Block 147 — chunks done, waiting flush...
I/flutter (24402): [OTA 14:04:32.115] Block 147 — flush done, sending BLOCK_CHECK...
I/flutter (24402): [OTA 14:04:32.115] >> CMD 0x06 (1 bytes)
I/flutter (24402): [OTA 14:04:33.024] << CMD 0x06 done
I/flutter (24402): [LOG] [OTA] BLOCK_CHECK bitmap: 0x06 0xff 0xff 0xff 0xff 0xff 0xff
I/flutter (24402): [OTA 14:04:33.178] BLOCK_CHECK bitmap: [6, 255, 255, 255, 255, 255, 255]
I/flutter (24402): [OTA 14:04:33.179] >> CMD 0x08 (1 bytes)
I/flutter (24402): [OTA 14:04:33.293] << CMD 0x08 done
I/flutter (24402): [LOG] [OTA] Block 148/148 complete — 1207136/1207136 bytes
I/flutter (24402): [OTA 14:04:33.294] Block 147 complete — 1207136/1207136 bytes
I/flutter (24402): [OTA 14:04:33.296] >> CMD 0x09 (1 bytes)
I/flutter (24402): [OTA 14:04:33.358] << CMD 0x09 done
I/flutter (24402): [LOG] [OTA] VERIFY ok
I/flutter (24402): [OTA 14:04:33.359] >> CMD 0x0a (1 bytes)
I/flutter (24402): [OTA 14:04:33.413] << CMD 0x0a done
I/flutter (24402): [LOG] [OTA] APPLY ok
I/flutter (24402): [OTA 14:04:33.414] >> CMD 0x0b (1 bytes)
I/flutter (24402): [OTA 14:04:33.464] << CMD 0x0b done
I/flutter (24402): [LOG] [OTA] RESTART sent — device rebooting
I/flutter (24402): [OTA] RESTART sent — device will reboot
I/flutter (24402): [LOG] OTA complete — device rebooting
D/BluetoothGatt(24402): onClientConnectionState() - status=0 clientIf=5 device=0C4EA0_6
D/BluetoothGatt(24402): close()
D/BluetoothGatt(24402): unregisterApp() - mClientIf=5