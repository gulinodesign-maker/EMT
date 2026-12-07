# BUILD HISTORY — Registro permanente delle CI EMT

Registro tecnico delle esecuzioni **Compila Ecojumbo (iOS)**. Dall'attivazione del workflow `Registra esiti build EMT`, ogni esecuzione terminata (successo, errore, annullamento o timeout) produce qui una voce con metadati GitHub verificabili. Il workflow di registrazione **non compila l'app**, non carica su TestFlight e non sostituisce la lettura dei log originali.

Le informazioni sui test e sulla compilazione derivano dagli **esiti effettivi dei passaggi GitHub Actions**; una fase saltata è `non eseguita`, mai `riuscita`. Non vengono salvati log grezzi, token, credenziali né segreti. Data e ora sono in **UTC**, ove non diversamente indicato. I file cambiati sono recuperati da GitHub per il commit SHA, non ricostruiti dalla conversazione. Se l'API non li fornisce sono segnati `non disponibili`.

L'aggiornamento usa il `GITHUB_TOKEN` del workflow, con privilegi limitati. Se `main` vieta il push del bot, un ramo di fallback conserva un tentativo di registrazione; il workflow segnala l'errore, senza fingere che `main` sia aggiornato. Leggere [STATO_PROGETTO.md](STATO_PROGETTO.md) per le decisioni e gli impegni utente non ricavabili dai log.

## Registro automatico

<!-- BUILD_HISTORY_AUTO_START -->
<!-- EMT_RUN:47863571008:ATTEMPT:1 -->
### 2026-12-07T16:12:41Z — CI #511 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 47863571008](https://github.com/gulinodesign-maker/EMT/actions/runs/47863571008); avvio 2026-12-07T16:12:41Z UTC; aggiornamento finale 2026-12-07T16:18:57Z UTC; registrazione 2026-12-07T16:19:14+00:00 UTC; evento push.
- **Commit:** [0f40f7409496](https://github.com/gulinodesign-maker/EMT/commit/0f40f7409496a52e70ceeacb526af0fb012d305d); versione **1.0**; build **151**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo/Models/GPSRideManager.swift, STATO_PROGETTO.md, Tests/verify_trip151.py.

<!-- EMT_RUN:47833100267:ATTEMPT:1 -->
### 2026-12-07T13:40:21Z — CI #510 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 47833100267](https://github.com/gulinodesign-maker/EMT/actions/runs/47833100267); avvio 2026-12-07T13:40:21Z UTC; aggiornamento finale 2026-12-07T13:43:13Z UTC; registrazione 2026-12-07T13:43:22+00:00 UTC; evento push.
- **Commit:** [03d71f21e734](https://github.com/gulinodesign-maker/EMT/commit/03d71f21e73425f01ab0034ec00f49813a684fb8); versione **1.0**; build **151**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **fase riuscita, workflow complessivo failure**; Test protocollo JK Bluetooth (sola lettura): **fase riuscita, workflow complessivo failure**; Test barre dinamiche: **fase riuscita, workflow complessivo failure**.
- **Compilazione simulatore:** **FAILURE**.
- **Errori rilevati:** Compila app per simulatore iOS (senza firma Apple). Dettagli nei log GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Bluetooth/JKBluetoothManager.swift, Ecojumbo/Models/GPSRideManager.swift, Ecojumbo/Views/EcojumboRootView.swift, STATO_PROGETTO.md, Tests/verify_can143.py, Tests/verify_can144.py, Tests/verify_can145.py, Tests/verify_can147.py, Tests/verify_can148.py, Tests/verify_can149.py, Tests/verify_package.py, Tests/verify_trip151.py.

<!-- EMT_RUN:47814537762:ATTEMPT:1 -->
### 2026-12-07T11:53:32Z — CI #509 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 47814537762](https://github.com/gulinodesign-maker/EMT/actions/runs/47814537762); avvio 2026-12-07T11:53:32Z UTC; aggiornamento finale 2026-12-07T11:57:39Z UTC; registrazione 2026-12-07T11:57:51+00:00 UTC; evento push.
- **Commit:** [70a055457ff2](https://github.com/gulinodesign-maker/EMT/commit/70a055457ff2298e16a20aa82cdb0714c4901cdc); versione **1.0**; build **150**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Bluetooth/JKBluetoothManager.swift, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/OtherViews.swift, STATO_PROGETTO.md, Tests/verify_can143.py, Tests/verify_can144.py, Tests/verify_can145.py, Tests/verify_can147.py, Tests/verify_can148.py, Tests/verify_can149.py, Tests/verify_can150.py, Tests/verify_package.py.

<!-- EMT_RUN:47810260760:ATTEMPT:1 -->
### 2026-12-07T11:27:22Z — CI #508 · emt-150-immediate-soc · tentativo 1

- **Esecuzione:** [GitHub Actions 47810260760](https://github.com/gulinodesign-maker/EMT/actions/runs/47810260760); avvio 2026-12-07T11:27:22Z UTC; aggiornamento finale 2026-12-07T11:31:32Z UTC; registrazione 2026-12-07T11:31:42+00:00 UTC; evento pull_request.
- **Commit:** [25449da9fea2](https://github.com/gulinodesign-maker/EMT/commit/25449da9fea23f8727fc00d35d13dd4d764eccab); versione **1.0**; build **150**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo/Views/CockpitComponents.swift.

<!-- EMT_RUN:47785347111:ATTEMPT:1 -->
### 2026-12-07T08:58:38Z — CI #507 · emt-150-immediate-soc · tentativo 1

- **Esecuzione:** [GitHub Actions 47785347111](https://github.com/gulinodesign-maker/EMT/actions/runs/47785347111); avvio 2026-12-07T08:58:38Z UTC; aggiornamento finale 2026-12-07T09:02:16Z UTC; registrazione 2026-12-07T09:02:26+00:00 UTC; evento pull_request.
- **Commit:** [f53f5fab41b4](https://github.com/gulinodesign-maker/EMT/commit/f53f5fab41b42cf7c6047fded6f71f726675a938); versione **1.0**; build **150**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **fase riuscita, workflow complessivo failure**; Test protocollo JK Bluetooth (sola lettura): **fase riuscita, workflow complessivo failure**; Test barre dinamiche: **fase riuscita, workflow complessivo failure**.
- **Compilazione simulatore:** **FAILURE**.
- **Errori rilevati:** Compila app per simulatore iOS (senza firma Apple). Dettagli nei log GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Bluetooth/JKBluetoothManager.swift, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/OtherViews.swift, STATO_PROGETTO.md, Tests/verify_can143.py, Tests/verify_can144.py, Tests/verify_can145.py, Tests/verify_can147.py, Tests/verify_can148.py, Tests/verify_can149.py, Tests/verify_can150.py, Tests/verify_package.py.

<!-- EMT_RUN:47780491969:ATTEMPT:1 -->
### 2026-12-07T08:27:17Z — CI #506 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 47780491969](https://github.com/gulinodesign-maker/EMT/actions/runs/47780491969); avvio 2026-12-07T08:27:17Z UTC; aggiornamento finale 2026-12-07T08:27:56Z UTC; registrazione 2026-12-07T08:28:09+00:00 UTC; evento push.
- **Commit:** [e24ec11aed8a](https://github.com/gulinodesign-maker/EMT/commit/e24ec11aed8a419b97c824fed9e4ad4333bf981b); versione **1.0**; build **149**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** BUILD149-LEGGIMI.txt, Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Bluetooth/JKBluetoothManager.swift, Ecojumbo/Views/OtherViews.swift, Tests/verify_can143.py, Tests/verify_can144.py, Tests/verify_can145.py, Tests/verify_can147.py, Tests/verify_can148.py, Tests/verify_can149.py, Tests/verify_package.py.

<!-- EMT_RUN:47662538951:ATTEMPT:1 -->
### 2026-12-06T14:43:22Z — CI #505 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 47662538951](https://github.com/gulinodesign-maker/EMT/actions/runs/47662538951); avvio 2026-12-06T14:43:22Z UTC; aggiornamento finale 2026-12-06T14:47:15Z UTC; registrazione 2026-12-06T14:47:24+00:00 UTC; evento push.
- **Commit:** [15e11340240b](https://github.com/gulinodesign-maker/EMT/commit/15e11340240b78da3f770902c3a8c346dc5c228e); versione **1.0**; build **148**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **fase riuscita, workflow complessivo failure**; Test protocollo JK Bluetooth (sola lettura): **fase riuscita, workflow complessivo failure**; Test barre dinamiche: **fase riuscita, workflow complessivo failure**.
- **Compilazione simulatore:** **FAILURE**.
- **Errori rilevati:** Compila app per simulatore iOS (senza firma Apple). Dettagli nei log GitHub.
- **File modificati nel commit:** BUILD148-LEGGIMI.txt, Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Bluetooth/JKBluetoothManager.swift, Ecojumbo/EcojumboApp.swift, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/OtherViews.swift, Tests/verify_can143.py, Tests/verify_can144.py, Tests/verify_can145.py, Tests/verify_can147.py, Tests/verify_can148.py, Tests/verify_package.py.

<!-- EMT_RUN:47653264251:ATTEMPT:1 -->
### 2026-12-06T13:08:59Z — CI #504 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 47653264251](https://github.com/gulinodesign-maker/EMT/actions/runs/47653264251); avvio 2026-12-06T13:08:59Z UTC; aggiornamento finale 2026-12-06T13:15:25Z UTC; registrazione 2026-12-06T13:15:40+00:00 UTC; evento push.
- **Commit:** [3cef87421f0e](https://github.com/gulinodesign-maker/EMT/commit/3cef87421f0e942eeb783e309692d0185aed5e3c); versione **1.0**; build **147**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **fase riuscita, workflow complessivo failure**; Test protocollo JK Bluetooth (sola lettura): **fase riuscita, workflow complessivo failure**; Test barre dinamiche: **fase riuscita, workflow complessivo failure**.
- **Compilazione simulatore:** **FAILURE**.
- **Errori rilevati:** Compila app per simulatore iOS (senza firma Apple). Dettagli nei log GitHub.
- **File modificati nel commit:** BUILD147-LEGGIMI.txt, Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Bluetooth/JKBluetoothManager.swift, Ecojumbo/Views/OtherViews.swift, Tests/verify_can143.py, Tests/verify_can144.py, Tests/verify_can145.py, Tests/verify_can146.py, Tests/verify_can147.py, Tests/verify_package.py.

<!-- EMT_RUN:47650650594:ATTEMPT:1 -->
### 2026-12-06T12:41:01Z — CI #503 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 47650650594](https://github.com/gulinodesign-maker/EMT/actions/runs/47650650594); avvio 2026-12-06T12:41:01Z UTC; aggiornamento finale 2026-12-06T12:44:20Z UTC; registrazione 2026-12-06T12:44:31+00:00 UTC; evento push.
- **Commit:** [dd47e911fa80](https://github.com/gulinodesign-maker/EMT/commit/dd47e911fa80aa4ea6e5fc9d014487b0fe5cad77); versione **1.0**; build **146**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **fase riuscita, workflow complessivo failure**; Test protocollo JK Bluetooth (sola lettura): **fase riuscita, workflow complessivo failure**; Test barre dinamiche: **fase riuscita, workflow complessivo failure**.
- **Compilazione simulatore:** **FAILURE**.
- **Errori rilevati:** Compila app per simulatore iOS (senza firma Apple). Dettagli nei log GitHub.
- **File modificati nel commit:** BUILD146-LEGGIMI.txt, Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Bluetooth/JKBluetoothManager.swift, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/OtherViews.swift, Tests/verify_can143.py, Tests/verify_can144.py, Tests/verify_can145.py, Tests/verify_can146.py, Tests/verify_package.py.

<!-- EMT_RUN:47649229056:ATTEMPT:1 -->
### 2026-12-06T12:26:05Z — CI #502 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 47649229056](https://github.com/gulinodesign-maker/EMT/actions/runs/47649229056); avvio 2026-12-06T12:26:05Z UTC; aggiornamento finale 2026-12-06T12:30:07Z UTC; registrazione 2026-12-06T12:30:18+00:00 UTC; evento push.
- **Commit:** [549fb9353686](https://github.com/gulinodesign-maker/EMT/commit/549fb935368697292fde88031e8af13553a9072f); versione **1.0**; build **145**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **fase riuscita, workflow complessivo failure**; Test protocollo JK Bluetooth (sola lettura): **fase riuscita, workflow complessivo failure**; Test barre dinamiche: **fase riuscita, workflow complessivo failure**.
- **Compilazione simulatore:** **FAILURE**.
- **Errori rilevati:** Compila app per simulatore iOS (senza firma Apple). Dettagli nei log GitHub.
- **File modificati nel commit:** BUILD145-LEGGIMI.txt, Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/OtherViews.swift, Tests/verify_can143.py, Tests/verify_can144.py, Tests/verify_can145.py, Tests/verify_package.py.

<!-- EMT_RUN:47567499967:ATTEMPT:1 -->
### 2026-12-05T20:47:58Z — CI #501 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 47567499967](https://github.com/gulinodesign-maker/EMT/actions/runs/47567499967); avvio 2026-12-05T20:47:58Z UTC; aggiornamento finale 2026-12-05T20:49:57Z UTC; registrazione 2026-12-05T20:50:07+00:00 UTC; evento push.
- **Commit:** [ef9bad7200f9](https://github.com/gulinodesign-maker/EMT/commit/ef9bad7200f9c788573779c3e0bbeb7d55f945cd); versione **1.0**; build **144**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **fase riuscita, workflow complessivo failure**; Test protocollo JK Bluetooth (sola lettura): **fase riuscita, workflow complessivo failure**; Test barre dinamiche: **fase riuscita, workflow complessivo failure**.
- **Compilazione simulatore:** **FAILURE**.
- **Errori rilevati:** Compila app per simulatore iOS (senza firma Apple). Dettagli nei log GitHub.
- **File modificati nel commit:** BUILD144-LEGGIMI.txt, Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Bluetooth/JKBluetoothManager.swift, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/OtherViews.swift, Tests/verify_can143.py, Tests/verify_can144.py, Tests/verify_package.py.

<!-- EMT_RUN:47523713769:ATTEMPT:1 -->
### 2026-12-05T13:12:10Z — CI #500 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 47523713769](https://github.com/gulinodesign-maker/EMT/actions/runs/47523713769); avvio 2026-12-05T13:12:10Z UTC; aggiornamento finale 2026-12-05T13:15:05Z UTC; registrazione 2026-12-05T13:15:13+00:00 UTC; evento push.
- **Commit:** [8e2660de46ad](https://github.com/gulinodesign-maker/EMT/commit/8e2660de46ad10a7c18217428b8f91602d35195d); versione **1.0**; build **143**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **fase riuscita, workflow complessivo failure**; Test protocollo JK Bluetooth (sola lettura): **fase riuscita, workflow complessivo failure**; Test barre dinamiche: **fase riuscita, workflow complessivo failure**.
- **Compilazione simulatore:** **FAILURE**.
- **Errori rilevati:** Compila app per simulatore iOS (senza firma Apple). Dettagli nei log GitHub.
- **File modificati nel commit:** BUILD143-LEGGIMI.txt, Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Bluetooth/JKBluetoothManager.swift, Ecojumbo/EcojumboApp.swift, Ecojumbo/Views/OtherViews.swift, Tests/verify_can142.py, Tests/verify_can143.py, Tests/verify_package.py.

<!-- EMT_RUN:47500318838:ATTEMPT:1 -->
### 2026-12-05T08:40:35Z — CI #499 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 47500318838](https://github.com/gulinodesign-maker/EMT/actions/runs/47500318838); avvio 2026-12-05T08:40:35Z UTC; aggiornamento finale 2026-12-05T08:41:09Z UTC; registrazione 2026-12-05T08:41:22+00:00 UTC; evento push.
- **Commit:** [799fb15ac1d3](https://github.com/gulinodesign-maker/EMT/commit/799fb15ac1d3446f51044c5241b44fd2c7777f44); versione **1.0**; build **142**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Bluetooth/JKBluetoothManager.swift, Ecojumbo/EcojumboApp.swift, Ecojumbo/Models/GPSRideManager.swift, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/OtherViews.swift, Tests/verify_can142.py.

<!-- EMT_RUN:45351500062:ATTEMPT:1 -->
### 2026-11-24T07:53:32Z — CI #498 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 45351500062](https://github.com/gulinodesign-maker/EMT/actions/runs/45351500062); avvio 2026-11-24T07:53:32Z UTC; aggiornamento finale 2026-11-24T07:57:49Z UTC; registrazione 2026-11-24T07:58:02+00:00 UTC; evento push.
- **Commit:** [8f1a123085cd](https://github.com/gulinodesign-maker/EMT/commit/8f1a123085cd6807ec792928207ed4e667c26951); versione **1.0**; build **141**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** .github/workflows/ios-build.yml, Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/CockpitTabs.swift, Tests/verify_audi_theme_preset.py, Tests/verify_battery_rail_range49.py, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build114_full_themes_swatches_trip.py, Tests/verify_build115_universal_vehicle_mode.py, Tests/verify_build116_manual_km_since_full.py, Tests/verify_build117_universal_bridge_arrows.py, Tests/verify_build121_restore_117.py, Tests/verify_build122_audi_release.py, Tests/verify_build124_restore122.py, Tests/verify_build125_inclinometer.py, Tests/verify_build126_inclinometer_visual_theme.py, Tests/verify_build127_inclinometer_full_circle_axes.py, Tests/verify_build128_inclinometer_vehicle_axes.py, Tests/verify_build129_inclinometer_gravity_real_angles.py, Tests/verify_build130_rear_facing_pitch.py, Tests/verify_build131_inclinometer_large_dials.py, Tests/verify_build132_navigation_destination_icons.py, Tests/verify_build133_inclinometer_card_layout.py, Tests/verify_build134_inclinometer_lower_reset_chamfer.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_gps_speed_build33.py, Tests/verify_landscape_geometry.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_map_contour_build48.py, Tests/verify_map_fade_build47.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_trip_altitude.py, Tests/verify_version.py.

<!-- EMT_RUN:45337881331:ATTEMPT:1 -->
### 2026-11-24T06:05:38Z — CI #497 · feature/build136-concentric-pill · tentativo 1

- **Esecuzione:** [GitHub Actions 45337881331](https://github.com/gulinodesign-maker/EMT/actions/runs/45337881331); avvio 2026-11-24T06:05:38Z UTC; aggiornamento finale 2026-11-24T06:09:49Z UTC; registrazione 2026-11-24T06:10:01+00:00 UTC; evento pull_request.
- **Commit:** [ea3cb420dda2](https://github.com/gulinodesign-maker/EMT/commit/ea3cb420dda28e959c1445d59f0cb532b67e01c2); versione **1.0**; build **141**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** .github/workflows/ios-build.yml, Tests/verify_audi_theme_preset.py, Tests/verify_battery_rail_range49.py, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build114_full_themes_swatches_trip.py, Tests/verify_build115_universal_vehicle_mode.py, Tests/verify_build116_manual_km_since_full.py, Tests/verify_build117_universal_bridge_arrows.py, Tests/verify_build121_restore_117.py, Tests/verify_build122_audi_release.py, Tests/verify_build124_restore122.py, Tests/verify_build125_inclinometer.py, Tests/verify_build126_inclinometer_visual_theme.py, Tests/verify_build127_inclinometer_full_circle_axes.py, Tests/verify_build128_inclinometer_vehicle_axes.py, Tests/verify_build129_inclinometer_gravity_real_angles.py, Tests/verify_build130_rear_facing_pitch.py, Tests/verify_build131_inclinometer_large_dials.py, Tests/verify_build132_navigation_destination_icons.py, Tests/verify_build133_inclinometer_card_layout.py, Tests/verify_build134_inclinometer_lower_reset_chamfer.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_gps_speed_build33.py, Tests/verify_landscape_geometry.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_map_contour_build48.py, Tests/verify_map_fade_build47.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_trip_altitude.py.

<!-- EMT_RUN:45337799162:ATTEMPT:1 -->
### 2026-11-24T06:05:01Z — CI #496 · feature/build136-concentric-pill · tentativo 1

- **Esecuzione:** [GitHub Actions 45337799162](https://github.com/gulinodesign-maker/EMT/actions/runs/45337799162); avvio 2026-11-24T06:05:01Z UTC; aggiornamento finale 2026-11-24T06:05:32Z UTC; registrazione 2026-11-24T06:05:43+00:00 UTC; evento pull_request.
- **Commit:** [3073cd2e29a6](https://github.com/gulinodesign-maker/EMT/commit/3073cd2e29a68bdde5f4b0818776167d4b22fbf8); versione **1.0**; build **141**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_version.py.

<!-- EMT_RUN:45336762492:ATTEMPT:1 -->
### 2026-11-24T05:56:09Z — CI #495 · feature/build136-concentric-pill · tentativo 1

- **Esecuzione:** [GitHub Actions 45336762492](https://github.com/gulinodesign-maker/EMT/actions/runs/45336762492); avvio 2026-11-24T05:56:09Z UTC; aggiornamento finale 2026-11-24T05:56:37Z UTC; registrazione 2026-11-24T05:57:00+00:00 UTC; evento pull_request.
- **Commit:** [8589a7b5b7ff](https://github.com/gulinodesign-maker/EMT/commit/8589a7b5b7ff30502961451dad8fd1ff5d2fc574); versione **1.0**; build **141**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj.

<!-- EMT_RUN:45336754350:ATTEMPT:1 -->
### 2026-11-24T05:56:04Z — CI #494 · feature/build136-concentric-pill · tentativo 1

- **Esecuzione:** [GitHub Actions 45336754350](https://github.com/gulinodesign-maker/EMT/actions/runs/45336754350); avvio 2026-11-24T05:56:04Z UTC; aggiornamento finale 2026-11-24T05:56:37Z UTC; registrazione 2026-11-24T05:56:48+00:00 UTC; evento pull_request.
- **Commit:** [a7fb54f1a3c7](https://github.com/gulinodesign-maker/EMT/commit/a7fb54f1a3c70b6e312ea989c20fac8cca7ab828); versione **1.0**; build **140**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Ecojumbo/Views/CockpitComponents.swift.

<!-- EMT_RUN:45279465650:ATTEMPT:1 -->
### 2026-11-23T22:25:02Z — CI #493 · feature/build136-concentric-pill · tentativo 1

- **Esecuzione:** [GitHub Actions 45279465650](https://github.com/gulinodesign-maker/EMT/actions/runs/45279465650); avvio 2026-11-23T22:25:02Z UTC; aggiornamento finale 2026-11-23T22:25:56Z UTC; registrazione 2026-11-23T22:26:08+00:00 UTC; evento pull_request.
- **Commit:** [13c5bbfd3058](https://github.com/gulinodesign-maker/EMT/commit/13c5bbfd305869857492530a287b78c5c2c0d30e); versione **1.0**; build **140**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitTabs.swift.

<!-- EMT_RUN:45279226172:ATTEMPT:1 -->
### 2026-11-23T22:23:34Z — CI #492 · feature/build136-concentric-pill · tentativo 1

- **Esecuzione:** [GitHub Actions 45279226172](https://github.com/gulinodesign-maker/EMT/actions/runs/45279226172); avvio 2026-11-23T22:23:34Z UTC; aggiornamento finale 2026-11-23T22:24:13Z UTC; registrazione 2026-11-23T22:24:28+00:00 UTC; evento pull_request.
- **Commit:** [777a64194848](https://github.com/gulinodesign-maker/EMT/commit/777a64194848b0f7bc74c74bb38a0bacd93f97df); versione **1.0**; build **139**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift.

<!-- EMT_RUN:45277350557:ATTEMPT:1 -->
### 2026-11-23T22:12:05Z — CI #491 · feature/build136-concentric-pill · tentativo 1

- **Esecuzione:** [GitHub Actions 45277350557](https://github.com/gulinodesign-maker/EMT/actions/runs/45277350557); avvio 2026-11-23T22:12:05Z UTC; aggiornamento finale 2026-11-23T22:12:45Z UTC; registrazione 2026-11-23T22:13:02+00:00 UTC; evento pull_request.
- **Commit:** [2aa02698864f](https://github.com/gulinodesign-maker/EMT/commit/2aa02698864f5aa2bf6b322216172003c34a9bd6); versione **1.0**; build **138**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift.

<!-- EMT_RUN:45275132762:ATTEMPT:1 -->
### 2026-11-23T21:59:05Z — CI #490 · feature/build136-concentric-pill · tentativo 1

- **Esecuzione:** [GitHub Actions 45275132762](https://github.com/gulinodesign-maker/EMT/actions/runs/45275132762); avvio 2026-11-23T21:59:05Z UTC; aggiornamento finale 2026-11-23T21:59:55Z UTC; registrazione 2026-11-23T22:00:05+00:00 UTC; evento pull_request.
- **Commit:** [e04458c77ec8](https://github.com/gulinodesign-maker/EMT/commit/e04458c77ec81f568ee2204e2e04101a6c6abec9); versione **1.0**; build **137**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj.

<!-- EMT_RUN:45274986222:ATTEMPT:1 -->
### 2026-11-23T21:58:10Z — CI #489 · feature/build136-concentric-pill · tentativo 1

- **Esecuzione:** [GitHub Actions 45274986222](https://github.com/gulinodesign-maker/EMT/actions/runs/45274986222); avvio 2026-11-23T21:58:10Z UTC; aggiornamento finale 2026-11-23T21:59:01Z UTC; registrazione 2026-11-23T21:59:11+00:00 UTC; evento pull_request.
- **Commit:** [29946b0c191b](https://github.com/gulinodesign-maker/EMT/commit/29946b0c191b2fe5a1122cb1771a18e1ca389980); versione **1.0**; build **135**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Ecojumbo/Views/CockpitComponents.swift.

<!-- EMT_RUN:45272260846:ATTEMPT:1 -->
### 2026-11-23T21:41:42Z — CI #488 · feature/build136-concentric-pill · tentativo 1

- **Esecuzione:** [GitHub Actions 45272260846](https://github.com/gulinodesign-maker/EMT/actions/runs/45272260846); avvio 2026-11-23T21:41:42Z UTC; aggiornamento finale 2026-11-23T21:42:37Z UTC; registrazione 2026-11-23T21:42:50+00:00 UTC; evento pull_request.
- **Commit:** [c4e929c9876c](https://github.com/gulinodesign-maker/EMT/commit/c4e929c9876cafee0b8db42618ac4859ffad37fc); versione **1.0**; build **135**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py.

<!-- EMT_RUN:45201157119:ATTEMPT:1 -->
### 2026-11-23T15:04:51Z — CI #487 · feature/build136-concentric-pill · tentativo 1

- **Esecuzione:** [GitHub Actions 45201157119](https://github.com/gulinodesign-maker/EMT/actions/runs/45201157119); avvio 2026-11-23T15:04:51Z UTC; aggiornamento finale 2026-11-23T15:05:40Z UTC; registrazione 2026-11-23T15:05:54+00:00 UTC; evento pull_request.
- **Commit:** [c475c4378400](https://github.com/gulinodesign-maker/EMT/commit/c475c43784001b1963df8b8da0f4c9c0fbbfc217); versione **1.0**; build **135**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Ecojumbo/Views/CockpitComponents.swift.

<!-- EMT_RUN:45198364404:ATTEMPT:1 -->
### 2026-11-23T14:49:35Z — CI #486 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 45198364404](https://github.com/gulinodesign-maker/EMT/actions/runs/45198364404); avvio 2026-11-23T14:49:35Z UTC; aggiornamento finale 2026-11-23T14:50:15Z UTC; registrazione 2026-11-23T14:50:35+00:00 UTC; evento push.
- **Commit:** [ad93c66b7bd7](https://github.com/gulinodesign-maker/EMT/commit/ad93c66b7bd7739b814f5c5737938c60a423cdc5); versione **1.0**; build **135**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/CockpitTabs.swift, Tests/verify_build125_inclinometer.py, Tests/verify_build126_inclinometer_visual_theme.py, Tests/verify_build127_inclinometer_full_circle_axes.py, Tests/verify_build129_inclinometer_gravity_real_angles.py, Tests/verify_build130_rear_facing_pitch.py, Tests/verify_build131_inclinometer_large_dials.py, Tests/verify_build133_inclinometer_card_layout.py, Tests/verify_build134_inclinometer_lower_reset_chamfer.py, Tests/verify_version.py.

<!-- EMT_RUN:45198283055:ATTEMPT:1 -->
### 2026-11-23T14:49:09Z — CI #482 · feature/compass-gforce-switch · tentativo 1

- **Esecuzione:** [GitHub Actions 45198283055](https://github.com/gulinodesign-maker/EMT/actions/runs/45198283055); avvio 2026-11-23T14:49:09Z UTC; aggiornamento finale 2026-11-23T14:50:02Z UTC; registrazione 2026-11-23T14:50:23+00:00 UTC; evento pull_request.
- **Commit:** [8458cdac7199](https://github.com/gulinodesign-maker/EMT/commit/8458cdac71999e2485c3845807fbb306b737bbdb); versione **1.0**; build **135**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build126_inclinometer_visual_theme.py.

<!-- EMT_RUN:45198329460:ATTEMPT:1 -->
### 2026-11-23T14:49:24Z — CI #485 · feature/compass-gforce-switch · tentativo 1

- **Esecuzione:** [GitHub Actions 45198329460](https://github.com/gulinodesign-maker/EMT/actions/runs/45198329460); avvio 2026-11-23T14:49:24Z UTC; aggiornamento finale 2026-11-23T14:49:58Z UTC; registrazione 2026-11-23T14:50:11+00:00 UTC; evento pull_request.
- **Commit:** [88834e911a10](https://github.com/gulinodesign-maker/EMT/commit/88834e911a10eab89a4fa73f298bc60ba8d5f778); versione **1.0**; build **135**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build133_inclinometer_card_layout.py.

<!-- EMT_RUN:45198309325:ATTEMPT:1 -->
### 2026-11-23T14:49:17Z — CI #484 · feature/compass-gforce-switch · tentativo 1

- **Esecuzione:** [GitHub Actions 45198309325](https://github.com/gulinodesign-maker/EMT/actions/runs/45198309325); avvio 2026-11-23T14:49:17Z UTC; aggiornamento finale 2026-11-23T14:49:45Z UTC; registrazione 2026-11-23T14:50:00+00:00 UTC; evento pull_request.
- **Commit:** [275270afca96](https://github.com/gulinodesign-maker/EMT/commit/275270afca96dd7dd40ddaaa72f0f61fea09a96e); versione **1.0**; build **135**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build130_rear_facing_pitch.py.

<!-- EMT_RUN:45198231975:ATTEMPT:1 -->
### 2026-11-23T14:48:52Z — CI #481 · feature/compass-gforce-switch · tentativo 1

- **Esecuzione:** [GitHub Actions 45198231975](https://github.com/gulinodesign-maker/EMT/actions/runs/45198231975); avvio 2026-11-23T14:48:52Z UTC; aggiornamento finale 2026-11-23T14:49:24Z UTC; registrazione 2026-11-23T14:49:49+00:00 UTC; evento pull_request.
- **Commit:** [38ff68de36ee](https://github.com/gulinodesign-maker/EMT/commit/38ff68de36ee77e274e19bfc7aa67306fcb46d04); versione **1.0**; build **135**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build134_inclinometer_lower_reset_chamfer.py.

<!-- EMT_RUN:45198223899:ATTEMPT:1 -->
### 2026-11-23T14:48:49Z — CI #480 · feature/compass-gforce-switch · tentativo 1

- **Esecuzione:** [GitHub Actions 45198223899](https://github.com/gulinodesign-maker/EMT/actions/runs/45198223899); avvio 2026-11-23T14:48:49Z UTC; aggiornamento finale 2026-11-23T14:49:21Z UTC; registrazione 2026-11-23T14:49:38+00:00 UTC; evento pull_request.
- **Commit:** [3a2f853e2d22](https://github.com/gulinodesign-maker/EMT/commit/3a2f853e2d227d6e5326beb5c95df766eb053f7d); versione **1.0**; build **135**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_version.py.

<!-- EMT_RUN:45197948001:ATTEMPT:1 -->
### 2026-11-23T14:47:19Z — CI #479 · feature/compass-gforce-switch · tentativo 1

- **Esecuzione:** [GitHub Actions 45197948001](https://github.com/gulinodesign-maker/EMT/actions/runs/45197948001); avvio 2026-11-23T14:47:19Z UTC; aggiornamento finale 2026-11-23T14:47:59Z UTC; registrazione 2026-11-23T14:48:17+00:00 UTC; evento pull_request.
- **Commit:** [fde1eebb1b0d](https://github.com/gulinodesign-maker/EMT/commit/fde1eebb1b0dcc63fe1a249920d8b97539da10aa); versione **1.0**; build **134**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Ecojumbo/Views/CockpitComponents.swift.

<!-- EMT_RUN:45197924263:ATTEMPT:1 -->
### 2026-11-23T14:47:11Z — CI #478 · feature/compass-gforce-switch · tentativo 1

- **Esecuzione:** [GitHub Actions 45197924263](https://github.com/gulinodesign-maker/EMT/actions/runs/45197924263); avvio 2026-11-23T14:47:11Z UTC; aggiornamento finale 2026-11-23T14:47:52Z UTC; registrazione 2026-11-23T14:48:06+00:00 UTC; evento pull_request.
- **Commit:** [06333934ed75](https://github.com/gulinodesign-maker/EMT/commit/06333934ed754b1ab993022b450b7565ad91a9a0); versione **1.0**; build **134**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Ecojumbo/Views/CockpitTabs.swift.

<!-- EMT_RUN:45197261542:ATTEMPT:1 -->
### 2026-11-23T14:43:30Z — CI #477 · feature/compass-gforce-switch · tentativo 1

- **Esecuzione:** [GitHub Actions 45197261542](https://github.com/gulinodesign-maker/EMT/actions/runs/45197261542); avvio 2026-11-23T14:43:30Z UTC; aggiornamento finale 2026-11-23T14:44:09Z UTC; registrazione 2026-11-23T14:44:22+00:00 UTC; evento pull_request.
- **Commit:** [a3cb9d6dd851](https://github.com/gulinodesign-maker/EMT/commit/a3cb9d6dd851eb84d0f11dbf882b57dcbb372c0b); versione **1.0**; build **134**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Ecojumbo/Views/CockpitComponents.swift.

<!-- EMT_RUN:45193389737:ATTEMPT:1 -->
### 2026-11-23T14:21:50Z — CI #476 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 45193389737](https://github.com/gulinodesign-maker/EMT/actions/runs/45193389737); avvio 2026-11-23T14:21:50Z UTC; aggiornamento finale 2026-11-23T14:25:14Z UTC; registrazione 2026-11-23T14:25:26+00:00 UTC; evento push.
- **Commit:** [364d800d82aa](https://github.com/gulinodesign-maker/EMT/commit/364d800d82aa0af0f584308fb9d2a25d7a313edf); versione **1.0**; build **134**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, STATO_PROGETTO.md, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build114_full_themes_swatches_trip.py, Tests/verify_build115_universal_vehicle_mode.py, Tests/verify_build116_manual_km_since_full.py, Tests/verify_build117_universal_bridge_arrows.py, Tests/verify_build121_restore_117.py, Tests/verify_build122_audi_release.py, Tests/verify_build124_restore122.py, Tests/verify_build125_inclinometer.py, Tests/verify_build126_inclinometer_visual_theme.py, Tests/verify_build127_inclinometer_full_circle_axes.py, Tests/verify_build129_inclinometer_gravity_real_angles.py, Tests/verify_build130_rear_facing_pitch.py, Tests/verify_build131_inclinometer_large_dials.py, Tests/verify_build132_navigation_destination_icons.py, Tests/verify_build133_inclinometer_card_layout.py, Tests/verify_build134_inclinometer_lower_reset_chamfer.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:45192558683:ATTEMPT:1 -->
### 2026-11-23T14:17:13Z — CI #475 · feature/inclinometer-reset-lower-chamfer-build134 · tentativo 1

- **Esecuzione:** [GitHub Actions 45192558683](https://github.com/gulinodesign-maker/EMT/actions/runs/45192558683); avvio 2026-11-23T14:17:13Z UTC; aggiornamento finale 2026-11-23T14:21:16Z UTC; registrazione 2026-11-23T14:21:27+00:00 UTC; evento pull_request.
- **Commit:** [6c011083d2d1](https://github.com/gulinodesign-maker/EMT/commit/6c011083d2d1556979c2598cca22f1891076ea38); versione **1.0**; build **134**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, STATO_PROGETTO.md, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build114_full_themes_swatches_trip.py, Tests/verify_build115_universal_vehicle_mode.py, Tests/verify_build116_manual_km_since_full.py, Tests/verify_build117_universal_bridge_arrows.py, Tests/verify_build121_restore_117.py, Tests/verify_build122_audi_release.py, Tests/verify_build124_restore122.py, Tests/verify_build125_inclinometer.py, Tests/verify_build126_inclinometer_visual_theme.py, Tests/verify_build127_inclinometer_full_circle_axes.py, Tests/verify_build129_inclinometer_gravity_real_angles.py, Tests/verify_build130_rear_facing_pitch.py, Tests/verify_build131_inclinometer_large_dials.py, Tests/verify_build132_navigation_destination_icons.py, Tests/verify_build133_inclinometer_card_layout.py, Tests/verify_build134_inclinometer_lower_reset_chamfer.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:45174955326:ATTEMPT:1 -->
### 2026-11-23T12:30:26Z — CI #474 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 45174955326](https://github.com/gulinodesign-maker/EMT/actions/runs/45174955326); avvio 2026-11-23T12:30:26Z UTC; aggiornamento finale 2026-11-23T12:34:37Z UTC; registrazione 2026-11-23T12:34:51+00:00 UTC; evento push.
- **Commit:** [d276225eacf3](https://github.com/gulinodesign-maker/EMT/commit/d276225eacf3bb3aefbdc80868f74445aab25b68); versione **1.0**; build **133**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, STATO_PROGETTO.md, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build114_full_themes_swatches_trip.py, Tests/verify_build115_universal_vehicle_mode.py, Tests/verify_build116_manual_km_since_full.py, Tests/verify_build117_universal_bridge_arrows.py, Tests/verify_build121_restore_117.py, Tests/verify_build122_audi_release.py, Tests/verify_build124_restore122.py, Tests/verify_build125_inclinometer.py, Tests/verify_build126_inclinometer_visual_theme.py, Tests/verify_build127_inclinometer_full_circle_axes.py, Tests/verify_build129_inclinometer_gravity_real_angles.py, Tests/verify_build130_rear_facing_pitch.py, Tests/verify_build131_inclinometer_large_dials.py, Tests/verify_build132_navigation_destination_icons.py, Tests/verify_build133_inclinometer_card_layout.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:45174164567:ATTEMPT:1 -->
### 2026-11-23T12:25:30Z — CI #472 · feature/inclinometer-card-and-telemetry-icons-build133 · tentativo 1

- **Esecuzione:** [GitHub Actions 45174164567](https://github.com/gulinodesign-maker/EMT/actions/runs/45174164567); avvio 2026-11-23T12:25:30Z UTC; aggiornamento finale 2026-11-23T12:30:14Z UTC; registrazione 2026-11-23T12:30:29+00:00 UTC; evento pull_request.
- **Commit:** [616fc10998a0](https://github.com/gulinodesign-maker/EMT/commit/616fc10998a0d277e8d30d85c353a5316b27aeb1); versione **1.0**; build **133**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_build129_inclinometer_gravity_real_angles.py.

<!-- EMT_RUN:45174650763:ATTEMPT:1 -->
### 2026-11-23T12:28:34Z — CI #473 · feature/inclinometer-card-restyle-build133 · tentativo 1

- **Esecuzione:** [GitHub Actions 45174650763](https://github.com/gulinodesign-maker/EMT/actions/runs/45174650763); avvio 2026-11-23T12:28:34Z UTC; aggiornamento finale 2026-11-23T12:29:09Z UTC; registrazione 2026-11-23T12:29:22+00:00 UTC; evento pull_request.
- **Commit:** [55f486a6a864](https://github.com/gulinodesign-maker/EMT/commit/55f486a6a8648b5752aaab920f5922b7bba0f2bd); versione **1.0**; build **133**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, STATO_PROGETTO.md, Tests/verify_build133_inclinometer_card.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:45174029168:ATTEMPT:1 -->
### 2026-11-23T12:24:39Z — CI #471 · feature/inclinometer-card-and-telemetry-icons-build133 · tentativo 1

- **Esecuzione:** [GitHub Actions 45174029168](https://github.com/gulinodesign-maker/EMT/actions/runs/45174029168); avvio 2026-11-23T12:24:39Z UTC; aggiornamento finale 2026-11-23T12:25:07Z UTC; registrazione 2026-11-23T12:25:19+00:00 UTC; evento pull_request.
- **Commit:** [a0040c3ca27f](https://github.com/gulinodesign-maker/EMT/commit/a0040c3ca27fec36b6fe10557064eec0dc280def); versione **1.0**; build **133**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** STATO_PROGETTO.md.

<!-- EMT_RUN:45171932319:ATTEMPT:1 -->
### 2026-11-23T12:11:24Z — CI #470 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 45171932319](https://github.com/gulinodesign-maker/EMT/actions/runs/45171932319); avvio 2026-11-23T12:11:24Z UTC; aggiornamento finale 2026-11-23T12:15:43Z UTC; registrazione 2026-11-23T12:15:59+00:00 UTC; evento push.
- **Commit:** [14a2c2863c2e](https://github.com/gulinodesign-maker/EMT/commit/14a2c2863c2e111fda1532e49a404130b32dcd60); versione **1.0**; build **132**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/EcojumboRootView.swift, STATO_PROGETTO.md, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build114_full_themes_swatches_trip.py, Tests/verify_build115_universal_vehicle_mode.py, Tests/verify_build116_manual_km_since_full.py, Tests/verify_build117_universal_bridge_arrows.py, Tests/verify_build121_restore_117.py, Tests/verify_build122_audi_release.py, Tests/verify_build124_restore122.py, Tests/verify_build125_inclinometer.py, Tests/verify_build126_inclinometer_visual_theme.py, Tests/verify_build127_inclinometer_full_circle_axes.py, Tests/verify_build129_inclinometer_gravity_real_angles.py, Tests/verify_build130_rear_facing_pitch.py, Tests/verify_build131_inclinometer_large_dials.py, Tests/verify_build132_navigation_destination_icons.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_landscape_geometry.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:45171175176:ATTEMPT:1 -->
### 2026-11-23T12:06:34Z — CI #469 · feature/cockpit-destination-icons-build132 · tentativo 1

- **Esecuzione:** [GitHub Actions 45171175176](https://github.com/gulinodesign-maker/EMT/actions/runs/45171175176); avvio 2026-11-23T12:06:34Z UTC; aggiornamento finale 2026-11-23T12:10:45Z UTC; registrazione 2026-11-23T12:10:55+00:00 UTC; evento pull_request.
- **Commit:** [41b49c2693a1](https://github.com/gulinodesign-maker/EMT/commit/41b49c2693a1afc154507dc03e3184ebcb47827d); versione **1.0**; build **132**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_landscape_geometry.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_telemetry_dock_build62.py.

<!-- EMT_RUN:45170820432:ATTEMPT:1 -->
### 2026-11-23T12:04:15Z — CI #468 · feature/cockpit-destination-icons-build132 · tentativo 1

- **Esecuzione:** [GitHub Actions 45170820432](https://github.com/gulinodesign-maker/EMT/actions/runs/45170820432); avvio 2026-11-23T12:04:15Z UTC; aggiornamento finale 2026-11-23T12:04:48Z UTC; registrazione 2026-11-23T12:05:07+00:00 UTC; evento pull_request.
- **Commit:** [41afd85e3298](https://github.com/gulinodesign-maker/EMT/commit/41afd85e3298ded60218f4d5eb8b126f1462c0f0); versione **1.0**; build **132**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build125_inclinometer.py, Tests/verify_cockpit.py.

<!-- EMT_RUN:45170552858:ATTEMPT:1 -->
### 2026-11-23T12:02:29Z — CI #467 · feature/cockpit-destination-icons-build132 · tentativo 1

- **Esecuzione:** [GitHub Actions 45170552858](https://github.com/gulinodesign-maker/EMT/actions/runs/45170552858); avvio 2026-11-23T12:02:29Z UTC; aggiornamento finale 2026-11-23T12:04:44Z UTC; registrazione 2026-11-23T12:04:54+00:00 UTC; evento pull_request.
- **Commit:** [a34c1512b114](https://github.com/gulinodesign-maker/EMT/commit/a34c1512b1147aa2e38b8a6eb8a8e67523a892ca); versione **1.0**; build **132**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python; Allega diagnostica di Xcode. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build114_full_themes_swatches_trip.py, Tests/verify_build115_universal_vehicle_mode.py, Tests/verify_build116_manual_km_since_full.py, Tests/verify_build117_universal_bridge_arrows.py, Tests/verify_build121_restore_117.py, Tests/verify_build122_audi_release.py, Tests/verify_build124_restore122.py, Tests/verify_build125_inclinometer.py, Tests/verify_build126_inclinometer_visual_theme.py, Tests/verify_build127_inclinometer_full_circle_axes.py, Tests/verify_build129_inclinometer_gravity_real_angles.py, Tests/verify_build130_rear_facing_pitch.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py.

<!-- EMT_RUN:45152627553:ATTEMPT:1 -->
### 2026-11-23T10:03:48Z — CI #466 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 45152627553](https://github.com/gulinodesign-maker/EMT/actions/runs/45152627553); avvio 2026-11-23T10:03:48Z UTC; aggiornamento finale 2026-11-23T10:07:53Z UTC; registrazione 2026-11-23T10:08:03+00:00 UTC; evento push.
- **Commit:** [7198b3721c68](https://github.com/gulinodesign-maker/EMT/commit/7198b3721c68545bfca1c4add78ed2e52f0af443); versione **1.0**; build **131**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build114_full_themes_swatches_trip.py, Tests/verify_build115_universal_vehicle_mode.py, Tests/verify_build116_manual_km_since_full.py, Tests/verify_build117_universal_bridge_arrows.py, Tests/verify_build121_restore_117.py, Tests/verify_build122_audi_release.py, Tests/verify_build124_restore122.py, Tests/verify_build125_inclinometer.py, Tests/verify_build126_inclinometer_visual_theme.py, Tests/verify_build127_inclinometer_full_circle_axes.py, Tests/verify_build129_inclinometer_gravity_real_angles.py, Tests/verify_build130_rear_facing_pitch.py, Tests/verify_build131_inclinometer_large_dials.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:45151983100:ATTEMPT:1 -->
### 2026-11-23T09:59:35Z — CI #465 · feature/inclinometer-larger-unlabeled-dials-build131 · tentativo 1

- **Esecuzione:** [GitHub Actions 45151983100](https://github.com/gulinodesign-maker/EMT/actions/runs/45151983100); avvio 2026-11-23T09:59:35Z UTC; aggiornamento finale 2026-11-23T10:03:36Z UTC; registrazione 2026-11-23T10:03:48+00:00 UTC; evento pull_request.
- **Commit:** [22a1734d7bb1](https://github.com/gulinodesign-maker/EMT/commit/22a1734d7bb106e3f246ae742430a7f1de8bcba6); versione **1.0**; build **131**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_version.py.

<!-- EMT_RUN:45127305156:ATTEMPT:1 -->
### 2026-11-23T06:54:22Z — CI #464 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 45127305156](https://github.com/gulinodesign-maker/EMT/actions/runs/45127305156); avvio 2026-11-23T06:54:22Z UTC; aggiornamento finale 2026-11-23T07:00:40Z UTC; registrazione 2026-11-23T07:00:51+00:00 UTC; evento push.
- **Commit:** [5d15fa381d68](https://github.com/gulinodesign-maker/EMT/commit/5d15fa381d68d55796a0a85885f958bc0b48ea85); versione **1.0**; build **130**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Models/VehicleInclinationMath.swift, Tests/VehicleInclinationMathTests.swift, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build114_full_themes_swatches_trip.py, Tests/verify_build115_universal_vehicle_mode.py, Tests/verify_build116_manual_km_since_full.py, Tests/verify_build117_universal_bridge_arrows.py, Tests/verify_build121_restore_117.py, Tests/verify_build122_audi_release.py, Tests/verify_build124_restore122.py, Tests/verify_build125_inclinometer.py, Tests/verify_build126_inclinometer_visual_theme.py, Tests/verify_build127_inclinometer_full_circle_axes.py, Tests/verify_build129_inclinometer_gravity_real_angles.py, Tests/verify_build130_rear_facing_pitch.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:45126728919:ATTEMPT:1 -->
### 2026-11-23T06:49:25Z — CI #462 · feature/inclinometer-rear-facing-pitch-sign-build130 · tentativo 1

- **Esecuzione:** [GitHub Actions 45126728919](https://github.com/gulinodesign-maker/EMT/actions/runs/45126728919); avvio 2026-11-23T06:49:25Z UTC; aggiornamento finale 2026-11-23T06:54:32Z UTC; registrazione 2026-11-23T06:54:42+00:00 UTC; evento pull_request.
- **Commit:** [9a681091b7a8](https://github.com/gulinodesign-maker/EMT/commit/9a681091b7a8570cc83da511640bb0bcdb68e849); versione **1.0**; build **130**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_version.py.

<!-- EMT_RUN:45126752719:ATTEMPT:1 -->
### 2026-11-23T06:49:37Z — CI #463 · feature/inclinometer-rear-facing-pitch-sign-build130 · tentativo 1

- **Esecuzione:** [GitHub Actions 45126752719](https://github.com/gulinodesign-maker/EMT/actions/runs/45126752719); avvio 2026-11-23T06:49:37Z UTC; aggiornamento finale 2026-11-23T06:54:08Z UTC; registrazione 2026-11-23T06:54:22+00:00 UTC; evento pull_request.
- **Commit:** [9e8acfd09aa6](https://github.com/gulinodesign-maker/EMT/commit/9e8acfd09aa6b49a3dc96b11c034a12fc7f70bc7); versione **1.0**; build **130**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_build130_rear_facing_pitch.py.

<!-- EMT_RUN:45125037627:ATTEMPT:1 -->
### 2026-11-23T06:34:45Z — CI #461 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 45125037627](https://github.com/gulinodesign-maker/EMT/actions/runs/45125037627); avvio 2026-11-23T06:34:45Z UTC; aggiornamento finale 2026-11-23T06:38:15Z UTC; registrazione 2026-11-23T06:38:25+00:00 UTC; evento push.
- **Commit:** [617b7b6600c2](https://github.com/gulinodesign-maker/EMT/commit/617b7b6600c2c9ed3129237983e436dff8610d06); versione **1.0**; build **129**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** .github/workflows/ios-build.yml, Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Models/GPSRideManager.swift, Ecojumbo/Models/VehicleInclinationMath.swift, Ecojumbo/Views/CockpitComponents.swift, Tests/VehicleInclinationMathTests.swift, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build114_full_themes_swatches_trip.py, Tests/verify_build115_universal_vehicle_mode.py, Tests/verify_build116_manual_km_since_full.py, Tests/verify_build117_universal_bridge_arrows.py, Tests/verify_build121_restore_117.py, Tests/verify_build122_audi_release.py, Tests/verify_build124_restore122.py, Tests/verify_build125_inclinometer.py, Tests/verify_build126_inclinometer_visual_theme.py, Tests/verify_build127_inclinometer_full_circle_axes.py, Tests/verify_build128_inclinometer_vehicle_axes.py, Tests/verify_build129_inclinometer_gravity_real_angles.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:45124692338:ATTEMPT:1 -->
### 2026-11-23T06:31:36Z — CI #460 · feature/inclinometer-gravity-real-angles-roll-fix-build129 · tentativo 1

- **Esecuzione:** [GitHub Actions 45124692338](https://github.com/gulinodesign-maker/EMT/actions/runs/45124692338); avvio 2026-11-23T06:31:36Z UTC; aggiornamento finale 2026-11-23T06:34:26Z UTC; registrazione 2026-11-23T06:34:38+00:00 UTC; evento pull_request.
- **Commit:** [b927ededd365](https://github.com/gulinodesign-maker/EMT/commit/b927ededd3653a04af6c6d53cae1c1321181327e); versione **1.0**; build **129**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_build124_restore122.py.

<!-- EMT_RUN:45124590340:ATTEMPT:1 -->
### 2026-11-23T06:30:46Z — CI #459 · feature/inclinometer-gravity-real-angles-roll-fix-build129 · tentativo 1

- **Esecuzione:** [GitHub Actions 45124590340](https://github.com/gulinodesign-maker/EMT/actions/runs/45124590340); avvio 2026-11-23T06:30:46Z UTC; aggiornamento finale 2026-11-23T06:31:20Z UTC; registrazione 2026-11-23T06:31:28+00:00 UTC; evento pull_request.
- **Commit:** [47af114912b2](https://github.com/gulinodesign-maker/EMT/commit/47af114912b2d6edf914c626b736f95955032f97); versione **1.0**; build **129**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Ecojumbo/Models/VehicleInclinationMath.swift.

<!-- EMT_RUN:45065546557:ATTEMPT:1 -->
### 2026-11-22T20:16:58Z — CI #458 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 45065546557](https://github.com/gulinodesign-maker/EMT/actions/runs/45065546557); avvio 2026-11-22T20:16:58Z UTC; aggiornamento finale 2026-11-22T20:21:43Z UTC; registrazione 2026-11-22T20:21:56+00:00 UTC; evento push.
- **Commit:** [74132245108c](https://github.com/gulinodesign-maker/EMT/commit/74132245108cadd24dc280e6aed3d2a8ce362079); versione **1.0**; build **128**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Models/GPSRideManager.swift, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build114_full_themes_swatches_trip.py, Tests/verify_build115_universal_vehicle_mode.py, Tests/verify_build116_manual_km_since_full.py, Tests/verify_build117_universal_bridge_arrows.py, Tests/verify_build121_restore_117.py, Tests/verify_build122_audi_release.py, Tests/verify_build124_restore122.py, Tests/verify_build125_inclinometer.py, Tests/verify_build126_inclinometer_visual_theme.py, Tests/verify_build127_inclinometer_full_circle_axes.py, Tests/verify_build128_inclinometer_vehicle_axes.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:45065145723:ATTEMPT:1 -->
### 2026-11-22T20:12:54Z — CI #457 · feature/inclinometer-swap-vehicle-axes-build128 · tentativo 1

- **Esecuzione:** [GitHub Actions 45065145723](https://github.com/gulinodesign-maker/EMT/actions/runs/45065145723); avvio 2026-11-22T20:12:54Z UTC; aggiornamento finale 2026-11-22T20:16:45Z UTC; registrazione 2026-11-22T20:16:59+00:00 UTC; evento pull_request.
- **Commit:** [b6691daf08d4](https://github.com/gulinodesign-maker/EMT/commit/b6691daf08d4d8d3332e6b1300b1ec8f4d97ea7a); versione **1.0**; build **128**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py.

<!-- EMT_RUN:45065124292:ATTEMPT:1 -->
### 2026-11-22T20:12:40Z — CI #456 · feature/inclinometer-swap-vehicle-axes-build128 · tentativo 1

- **Esecuzione:** [GitHub Actions 45065124292](https://github.com/gulinodesign-maker/EMT/actions/runs/45065124292); avvio 2026-11-22T20:12:40Z UTC; aggiornamento finale 2026-11-22T20:13:36Z UTC; registrazione 2026-11-22T20:13:45+00:00 UTC; evento pull_request.
- **Commit:** [974c307a6d67](https://github.com/gulinodesign-maker/EMT/commit/974c307a6d6701b817aa9fd3d02d4b483241daa0); versione **1.0**; build **128**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py.

<!-- EMT_RUN:45065102284:ATTEMPT:1 -->
### 2026-11-22T20:12:26Z — CI #455 · feature/inclinometer-swap-vehicle-axes-build128 · tentativo 1

- **Esecuzione:** [GitHub Actions 45065102284](https://github.com/gulinodesign-maker/EMT/actions/runs/45065102284); avvio 2026-11-22T20:12:26Z UTC; aggiornamento finale 2026-11-22T20:13:19Z UTC; registrazione 2026-11-22T20:13:31+00:00 UTC; evento pull_request.
- **Commit:** [aaa53934628d](https://github.com/gulinodesign-maker/EMT/commit/aaa53934628d85108da25be90be58592df7f00eb); versione **1.0**; build **128**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py.

<!-- EMT_RUN:45065062445:ATTEMPT:1 -->
### 2026-11-22T20:12:00Z — CI #454 · feature/inclinometer-swap-vehicle-axes-build128 · tentativo 1

- **Esecuzione:** [GitHub Actions 45065062445](https://github.com/gulinodesign-maker/EMT/actions/runs/45065062445); avvio 2026-11-22T20:12:00Z UTC; aggiornamento finale 2026-11-22T20:12:30Z UTC; registrazione 2026-11-22T20:12:41+00:00 UTC; evento pull_request.
- **Commit:** [3f48141b64e3](https://github.com/gulinodesign-maker/EMT/commit/3f48141b64e3dc3822c145b80f01b15a8980435b); versione **1.0**; build **128**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py.

<!-- EMT_RUN:45065038641:ATTEMPT:1 -->
### 2026-11-22T20:11:45Z — CI #453 · feature/inclinometer-swap-vehicle-axes-build128 · tentativo 1

- **Esecuzione:** [GitHub Actions 45065038641](https://github.com/gulinodesign-maker/EMT/actions/runs/45065038641); avvio 2026-11-22T20:11:45Z UTC; aggiornamento finale 2026-11-22T20:12:18Z UTC; registrazione 2026-11-22T20:12:30+00:00 UTC; evento pull_request.
- **Commit:** [12897fd52d00](https://github.com/gulinodesign-maker/EMT/commit/12897fd52d009059bb239a56a42afbae9eda0962); versione **1.0**; build **128**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build124_restore122.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py.

<!-- EMT_RUN:45065018076:ATTEMPT:1 -->
### 2026-11-22T20:11:34Z — CI #452 · feature/inclinometer-swap-vehicle-axes-build128 · tentativo 1

- **Esecuzione:** [GitHub Actions 45065018076](https://github.com/gulinodesign-maker/EMT/actions/runs/45065018076); avvio 2026-11-22T20:11:34Z UTC; aggiornamento finale 2026-11-22T20:12:10Z UTC; registrazione 2026-11-22T20:12:21+00:00 UTC; evento pull_request.
- **Commit:** [74e65169979f](https://github.com/gulinodesign-maker/EMT/commit/74e65169979f7986da0e84f461574de4a968415f); versione **1.0**; build **128**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build114_full_themes_swatches_trip.py, Tests/verify_build115_universal_vehicle_mode.py, Tests/verify_build116_manual_km_since_full.py, Tests/verify_build117_universal_bridge_arrows.py, Tests/verify_build121_restore_117.py, Tests/verify_build122_audi_release.py.

<!-- EMT_RUN:45064994165:ATTEMPT:1 -->
### 2026-11-22T20:11:19Z — CI #451 · feature/inclinometer-swap-vehicle-axes-build128 · tentativo 1

- **Esecuzione:** [GitHub Actions 45064994165](https://github.com/gulinodesign-maker/EMT/actions/runs/45064994165); avvio 2026-11-22T20:11:19Z UTC; aggiornamento finale 2026-11-22T20:11:55Z UTC; registrazione 2026-11-22T20:12:04+00:00 UTC; evento pull_request.
- **Commit:** [2c0e1fc9556a](https://github.com/gulinodesign-maker/EMT/commit/2c0e1fc9556a29369e391f2c8da9846d17aec93e); versione **1.0**; build **128**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py.

<!-- EMT_RUN:45064796019:ATTEMPT:1 -->
### 2026-11-22T20:09:15Z — CI #450 · feature/inclinometer-swap-vehicle-axes-build128 · tentativo 1

- **Esecuzione:** [GitHub Actions 45064796019](https://github.com/gulinodesign-maker/EMT/actions/runs/45064796019); avvio 2026-11-22T20:09:15Z UTC; aggiornamento finale 2026-11-22T20:10:01Z UTC; registrazione 2026-11-22T20:10:09+00:00 UTC; evento pull_request.
- **Commit:** [7b4911be76e3](https://github.com/gulinodesign-maker/EMT/commit/7b4911be76e3c9b5e6a58546e1d7b4475ce6ee1c); versione **1.0**; build **128**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build128_inclinometer_vehicle_axes.py.

<!-- EMT_RUN:45063145583:ATTEMPT:1 -->
### 2026-11-22T19:51:50Z — CI #449 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 45063145583](https://github.com/gulinodesign-maker/EMT/actions/runs/45063145583); avvio 2026-11-22T19:51:50Z UTC; aggiornamento finale 2026-11-22T19:56:30Z UTC; registrazione 2026-11-22T19:56:42+00:00 UTC; evento push.
- **Commit:** [1186e742472e](https://github.com/gulinodesign-maker/EMT/commit/1186e742472eb62b205e6f79de5359bb0ca9e287); versione **1.0**; build **127**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, STATO_PROGETTO.md, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build114_full_themes_swatches_trip.py, Tests/verify_build115_universal_vehicle_mode.py, Tests/verify_build116_manual_km_since_full.py, Tests/verify_build117_universal_bridge_arrows.py, Tests/verify_build121_restore_117.py, Tests/verify_build122_audi_release.py, Tests/verify_build124_restore122.py, Tests/verify_build125_inclinometer.py, Tests/verify_build126_inclinometer_visual_theme.py, Tests/verify_build127_inclinometer_full_circle_axes.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:45062684916:ATTEMPT:1 -->
### 2026-11-22T19:46:53Z — CI #448 · feature/inclinometer-360-correct-axes-build127 · tentativo 1

- **Esecuzione:** [GitHub Actions 45062684916](https://github.com/gulinodesign-maker/EMT/actions/runs/45062684916); avvio 2026-11-22T19:46:53Z UTC; aggiornamento finale 2026-11-22T19:51:28Z UTC; registrazione 2026-11-22T19:51:42+00:00 UTC; evento pull_request.
- **Commit:** [d1661d9de9ce](https://github.com/gulinodesign-maker/EMT/commit/d1661d9de9ceea346fc671300484b2260cc0b430); versione **1.0**; build **127**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, STATO_PROGETTO.md, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build114_full_themes_swatches_trip.py, Tests/verify_build115_universal_vehicle_mode.py, Tests/verify_build116_manual_km_since_full.py, Tests/verify_build117_universal_bridge_arrows.py, Tests/verify_build121_restore_117.py, Tests/verify_build122_audi_release.py, Tests/verify_build124_restore122.py, Tests/verify_build125_inclinometer.py, Tests/verify_build126_inclinometer_visual_theme.py, Tests/verify_build127_inclinometer_full_circle_axes.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:45059372883:ATTEMPT:1 -->
### 2026-11-22T19:11:48Z — CI #447 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 45059372883](https://github.com/gulinodesign-maker/EMT/actions/runs/45059372883); avvio 2026-11-22T19:11:48Z UTC; aggiornamento finale 2026-11-22T19:15:34Z UTC; registrazione 2026-11-22T19:15:50+00:00 UTC; evento push.
- **Commit:** [e73259431705](https://github.com/gulinodesign-maker/EMT/commit/e73259431705129e49d9ed2fe040d5b7ab4bab1b); versione **1.0**; build **126**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/CockpitTabs.swift, STATO_PROGETTO.md, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build114_full_themes_swatches_trip.py, Tests/verify_build115_universal_vehicle_mode.py, Tests/verify_build116_manual_km_since_full.py, Tests/verify_build117_universal_bridge_arrows.py, Tests/verify_build121_restore_117.py, Tests/verify_build122_audi_release.py, Tests/verify_build124_restore122.py, Tests/verify_build125_inclinometer.py, Tests/verify_build126_inclinometer_visual_theme.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:45058955666:ATTEMPT:1 -->
### 2026-11-22T19:07:32Z — CI #446 · feature/inclinometer-theme-layout-build126 · tentativo 1

- **Esecuzione:** [GitHub Actions 45058955666](https://github.com/gulinodesign-maker/EMT/actions/runs/45058955666); avvio 2026-11-22T19:07:32Z UTC; aggiornamento finale 2026-11-22T19:11:28Z UTC; registrazione 2026-11-22T19:11:41+00:00 UTC; evento pull_request.
- **Commit:** [701d524c8c53](https://github.com/gulinodesign-maker/EMT/commit/701d524c8c531c2fe493d288584f7838d9b152ec); versione **1.0**; build **126**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build92_twenty_shades.py.

<!-- EMT_RUN:45058833051:ATTEMPT:1 -->
### 2026-11-22T19:06:19Z — CI #445 · feature/inclinometer-theme-layout-build126 · tentativo 1

- **Esecuzione:** [GitHub Actions 45058833051](https://github.com/gulinodesign-maker/EMT/actions/runs/45058833051); avvio 2026-11-22T19:06:19Z UTC; aggiornamento finale 2026-11-22T19:07:01Z UTC; registrazione 2026-11-22T19:07:15+00:00 UTC; evento pull_request.
- **Commit:** [e52887394b72](https://github.com/gulinodesign-maker/EMT/commit/e52887394b72e64b861bd10a9c3138d47a8a8874); versione **1.0**; build **126**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build126_inclinometer_visual_theme.py.

<!-- EMT_RUN:45055454953:ATTEMPT:1 -->
### 2026-11-22T18:30:23Z — CI #444 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 45055454953](https://github.com/gulinodesign-maker/EMT/actions/runs/45055454953); avvio 2026-11-22T18:30:23Z UTC; aggiornamento finale 2026-11-22T18:34:16Z UTC; registrazione 2026-11-22T18:34:27+00:00 UTC; evento push.
- **Commit:** [48277c17d5c1](https://github.com/gulinodesign-maker/EMT/commit/48277c17d5c10564ad8dfa993e05e711f23c5b47); versione **1.0**; build **125**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Models/GPSRideManager.swift, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/EcojumboRootView.swift, STATO_PROGETTO.md, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build114_full_themes_swatches_trip.py, Tests/verify_build115_universal_vehicle_mode.py, Tests/verify_build116_manual_km_since_full.py, Tests/verify_build117_universal_bridge_arrows.py, Tests/verify_build121_restore_117.py, Tests/verify_build122_audi_release.py, Tests/verify_build124_restore122.py, Tests/verify_build125_inclinometer.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:45055025719:ATTEMPT:1 -->
### 2026-11-22T18:25:47Z — CI #443 · feature/inclinometer-home-build125 · tentativo 1

- **Esecuzione:** [GitHub Actions 45055025719](https://github.com/gulinodesign-maker/EMT/actions/runs/45055025719); avvio 2026-11-22T18:25:47Z UTC; aggiornamento finale 2026-11-22T18:30:02Z UTC; registrazione 2026-11-22T18:30:17+00:00 UTC; evento pull_request.
- **Commit:** [4a257f07a39c](https://github.com/gulinodesign-maker/EMT/commit/4a257f07a39c20e9374be2dfdff18cb6f2c7004a); versione **1.0**; build **125**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_build70_no_gradients_centered.py.

<!-- EMT_RUN:45054939967:ATTEMPT:1 -->
### 2026-11-22T18:24:55Z — CI #442 · feature/inclinometer-home-build125 · tentativo 1

- **Esecuzione:** [GitHub Actions 45054939967](https://github.com/gulinodesign-maker/EMT/actions/runs/45054939967); avvio 2026-11-22T18:24:55Z UTC; aggiornamento finale 2026-11-22T18:25:17Z UTC; registrazione 2026-11-22T18:25:25+00:00 UTC; evento pull_request.
- **Commit:** [01a50a0388b1](https://github.com/gulinodesign-maker/EMT/commit/01a50a0388b1883bea4530b121a9fb99734ea420); versione **1.0**; build **125**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build97_music_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py.

<!-- EMT_RUN:45054820856:ATTEMPT:1 -->
### 2026-11-22T18:23:39Z — CI #441 · feature/inclinometer-home-build125 · tentativo 1

- **Esecuzione:** [GitHub Actions 45054820856](https://github.com/gulinodesign-maker/EMT/actions/runs/45054820856); avvio 2026-11-22T18:23:39Z UTC; aggiornamento finale 2026-11-22T18:24:10Z UTC; registrazione 2026-11-22T18:24:19+00:00 UTC; evento pull_request.
- **Commit:** [3bba0500568a](https://github.com/gulinodesign-maker/EMT/commit/3bba0500568aae7d42e08ffdb13665d5192b6c73); versione **1.0**; build **125**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py.

<!-- EMT_RUN:44510476892:ATTEMPT:1 -->
### 2026-11-19T10:57:58Z — CI #440 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 44510476892](https://github.com/gulinodesign-maker/EMT/actions/runs/44510476892); avvio 2026-11-19T10:57:58Z UTC; aggiornamento finale 2026-11-19T11:03:54Z UTC; registrazione 2026-11-19T11:04:05+00:00 UTC; evento push.
- **Commit:** [40bc373fc8b0](https://github.com/gulinodesign-maker/EMT/commit/40bc373fc8b0f6b0946ca3a792cc208b8502b346); versione **1.0**; build **124**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** .github/workflows/ios-build.yml, Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CellsView.swift, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/CockpitTabs.swift, Ecojumbo/Views/EcoMusicCockpitPanel.swift, Ecojumbo/Views/EcojumboRootView.swift, Ecojumbo/Views/OtherViews.swift, STATO_PROGETTO.md, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build114_full_themes_swatches_trip.py, Tests/verify_build115_universal_vehicle_mode.py, Tests/verify_build116_manual_km_since_full.py, Tests/verify_build117_universal_bridge_arrows.py, Tests/verify_build121_restore_117.py, Tests/verify_build122_audi_release.py, Tests/verify_build124_restore122.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_build_history.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_liquid_glass_ios26.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_map_fade_build47.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:44509734937:ATTEMPT:1 -->
### 2026-11-19T10:52:56Z — CI #439 · restore-build122-release124 · tentativo 1

- **Esecuzione:** [GitHub Actions 44509734937](https://github.com/gulinodesign-maker/EMT/actions/runs/44509734937); avvio 2026-11-19T10:52:56Z UTC; aggiornamento finale 2026-11-19T10:57:17Z UTC; registrazione 2026-11-19T10:57:27+00:00 UTC; evento pull_request.
- **Commit:** [802f0478f456](https://github.com/gulinodesign-maker/EMT/commit/802f0478f4563bd132fc10f263543a6ccf65b829); versione **1.0**; build **124**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** .github/workflows/ios-build.yml, Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CellsView.swift, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/CockpitTabs.swift, Ecojumbo/Views/EcoMusicCockpitPanel.swift, Ecojumbo/Views/EcojumboRootView.swift, Ecojumbo/Views/OtherViews.swift, STATO_PROGETTO.md, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build114_full_themes_swatches_trip.py, Tests/verify_build115_universal_vehicle_mode.py, Tests/verify_build116_manual_km_since_full.py, Tests/verify_build117_universal_bridge_arrows.py, Tests/verify_build121_restore_117.py, Tests/verify_build122_audi_release.py, Tests/verify_build124_restore122.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_build_history.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_liquid_glass_ios26.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_map_fade_build47.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:44506093433:ATTEMPT:1 -->
### 2026-11-19T10:29:12Z — CI #438 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 44506093433](https://github.com/gulinodesign-maker/EMT/actions/runs/44506093433); avvio 2026-11-19T10:29:12Z UTC; aggiornamento finale 2026-11-19T10:32:35Z UTC; registrazione 2026-11-19T10:32:46+00:00 UTC; evento push.
- **Commit:** [7f9e191e83f2](https://github.com/gulinodesign-maker/EMT/commit/7f9e191e83f26ae342767e88bbdcf99e6c4e584a); versione **1.0**; build **123**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** .github/workflows/ios-build.yml, Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CellsView.swift, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/CockpitTabs.swift, Ecojumbo/Views/EcoMusicCockpitPanel.swift, Ecojumbo/Views/EcojumboRootView.swift, Ecojumbo/Views/OtherViews.swift, STATO_PROGETTO.md, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build114_full_themes_swatches_trip.py, Tests/verify_build115_universal_vehicle_mode.py, Tests/verify_build116_manual_km_since_full.py, Tests/verify_build117_universal_bridge_arrows.py, Tests/verify_build121_restore_117.py, Tests/verify_build122_audi_release.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_build_history.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_liquid_glass_ios26.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_map_fade_build47.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:44505398459:ATTEMPT:1 -->
### 2026-11-19T10:24:40Z — CI #437 · release/liquid-glass-123-verified · tentativo 1

- **Esecuzione:** [GitHub Actions 44505398459](https://github.com/gulinodesign-maker/EMT/actions/runs/44505398459); avvio 2026-11-19T10:24:40Z UTC; aggiornamento finale 2026-11-19T10:28:00Z UTC; registrazione 2026-11-19T10:28:12+00:00 UTC; evento pull_request.
- **Commit:** [8d59b0b634e0](https://github.com/gulinodesign-maker/EMT/commit/8d59b0b634e0a8ac307fb4ab1e2ecd4f8c7f5843); versione **1.0**; build **123**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** BUILD_HISTORY.md.

<!-- EMT_RUN:44504015272:ATTEMPT:1 -->
### 2026-11-19T10:15:49Z — CI #436 · feature/liquid-glass-ios26-build123 · tentativo 1

- **Esecuzione:** [GitHub Actions 44504015272](https://github.com/gulinodesign-maker/EMT/actions/runs/44504015272); avvio 2026-11-19T10:15:49Z UTC; aggiornamento finale 2026-11-19T10:16:19Z UTC; registrazione 2026-11-19T10:16:30+00:00 UTC; evento pull_request.
- **Commit:** [561099833c52](https://github.com/gulinodesign-maker/EMT/commit/561099833c52d90c209f5e6e19ccb80c6d1a0b5c); versione **1.0**; build **123**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** .github/workflows/ios-build.yml, BUILD_HISTORY.md, Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Assets.xcassets/AutoAudi.imageset/Contents.json, Ecojumbo/Assets.xcassets/AutoAudi.imageset/logo.svg, Ecojumbo/Views/CellsView.swift, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/CockpitTabs.swift, Ecojumbo/Views/EcoMusicCockpitPanel.swift, Ecojumbo/Views/EcojumboRootView.swift, Ecojumbo/Views/OtherViews.swift, STATO_PROGETTO.md, Tests/verify_audi_theme_preset.py, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build114_full_themes_swatches_trip.py, Tests/verify_build115_universal_vehicle_mode.py, Tests/verify_build116_manual_km_since_full.py, Tests/verify_build117_universal_bridge_arrows.py, Tests/verify_build121_restore_117.py, Tests/verify_build122_audi_release.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_liquid_glass_ios26.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:44490417404:ATTEMPT:1 -->
### 2026-11-19T08:46:08Z — CI #435 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 44490417404](https://github.com/gulinodesign-maker/EMT/actions/runs/44490417404); avvio 2026-11-19T08:46:08Z UTC; aggiornamento finale 2026-11-19T08:49:12Z UTC; registrazione 2026-11-19T08:49:24+00:00 UTC; evento push.
- **Commit:** [4af5bfb272dd](https://github.com/gulinodesign-maker/EMT/commit/4af5bfb272dd7ec0b01f32095fdd3c37924e9771); versione **1.0**; build **122**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Assets.xcassets/AutoAudi.imageset/Contents.json, Ecojumbo/Assets.xcassets/AutoAudi.imageset/logo.svg, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/CockpitTabs.swift, STATO_PROGETTO.md, Tests/verify_audi_theme_preset.py, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build114_full_themes_swatches_trip.py, Tests/verify_build115_universal_vehicle_mode.py, Tests/verify_build116_manual_km_since_full.py, Tests/verify_build117_universal_bridge_arrows.py, Tests/verify_build121_restore_117.py, Tests/verify_build122_audi_release.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:44489847748:ATTEMPT:1 -->
### 2026-11-19T08:42:12Z — CI #434 · feature/audi-automotive-preset · tentativo 1

- **Esecuzione:** [GitHub Actions 44489847748](https://github.com/gulinodesign-maker/EMT/actions/runs/44489847748); avvio 2026-11-19T08:42:12Z UTC; aggiornamento finale 2026-11-19T08:45:33Z UTC; registrazione 2026-11-19T08:45:42+00:00 UTC; evento pull_request.
- **Commit:** [285f96ba4140](https://github.com/gulinodesign-maker/EMT/commit/285f96ba41402ef6fc01ff5c98c30f897f4fe5c0); versione **1.0**; build **122**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, STATO_PROGETTO.md, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build114_full_themes_swatches_trip.py, Tests/verify_build115_universal_vehicle_mode.py, Tests/verify_build116_manual_km_since_full.py, Tests/verify_build117_universal_bridge_arrows.py, Tests/verify_build121_restore_117.py, Tests/verify_build122_audi_release.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:44348340169:ATTEMPT:1 -->
### 2026-11-18T16:32:06Z — CI #433 · feature/audi-automotive-preset · tentativo 1

- **Esecuzione:** [GitHub Actions 44348340169](https://github.com/gulinodesign-maker/EMT/actions/runs/44348340169); avvio 2026-11-18T16:32:06Z UTC; aggiornamento finale 2026-11-18T16:47:56Z UTC; registrazione 2026-11-18T16:48:09+00:00 UTC; evento pull_request.
- **Commit:** [adaf4f72e881](https://github.com/gulinodesign-maker/EMT/commit/adaf4f72e881dbeeff9f5bae77891f39ed45d5a6); versione **1.0**; build **121**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_audi_theme_preset.py.

<!-- EMT_RUN:44336469131:ATTEMPT:1 -->
### 2026-11-18T15:30:43Z — CI #432 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 44336469131](https://github.com/gulinodesign-maker/EMT/actions/runs/44336469131); avvio 2026-11-18T15:30:43Z UTC; aggiornamento finale 2026-11-18T15:34:23Z UTC; registrazione 2026-11-18T15:34:34+00:00 UTC; evento push.
- **Commit:** [fddbb8878ce5](https://github.com/gulinodesign-maker/EMT/commit/fddbb8878ce57e69454812bbdeb51b00e64c345e); versione **1.0**; build **121**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj.

<!-- EMT_RUN:44334403053:ATTEMPT:1 -->
### 2026-11-18T15:20:01Z — CI #431 · restore-build117-behavior-release121 · tentativo 1

- **Esecuzione:** [GitHub Actions 44334403053](https://github.com/gulinodesign-maker/EMT/actions/runs/44334403053); avvio 2026-11-18T15:20:01Z UTC; aggiornamento finale 2026-11-18T15:25:46Z UTC; registrazione 2026-11-18T15:25:59+00:00 UTC; evento pull_request.
- **Commit:** [886255edc424](https://github.com/gulinodesign-maker/EMT/commit/886255edc4249c3fbebffff690213531c042c882); versione **1.0**; build **121**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:44329013511:ATTEMPT:1 -->
### 2026-11-18T14:52:05Z — CI #430 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 44329013511](https://github.com/gulinodesign-maker/EMT/actions/runs/44329013511); avvio 2026-11-18T14:52:05Z UTC; aggiornamento finale 2026-11-18T14:55:49Z UTC; registrazione 2026-11-18T14:56:03+00:00 UTC; evento push.
- **Commit:** [5f4e040f932d](https://github.com/gulinodesign-maker/EMT/commit/5f4e040f932d59499a2e6d4b4c022e6e2a75b8b6); versione **1.0**; build **120**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Models/GPSRideManager.swift, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/OtherViews.swift, STATO_PROGETTO.md, Tests/verify_battery_rail_range49.py, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build114_full_themes_swatches_trip.py, Tests/verify_build115_universal_vehicle_mode.py, Tests/verify_build116_manual_km_since_full.py, Tests/verify_build117_universal_bridge_arrows.py, Tests/verify_build118_gps_speed_latency.py, Tests/verify_build119_gps_recovery.py, Tests/verify_build120_gps_tolerance_slider.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_gps_speed_build33.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_map_contour_build48.py, Tests/verify_map_fade_build47.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_trip_altitude.py, Tests/verify_version.py.

<!-- EMT_RUN:44317558539:ATTEMPT:1 -->
### 2026-11-18T13:48:56Z — CI #429 · build-120-gps-adjustable-display-tolerance · tentativo 1

- **Esecuzione:** [GitHub Actions 44317558539](https://github.com/gulinodesign-maker/EMT/actions/runs/44317558539); avvio 2026-11-18T13:48:56Z UTC; aggiornamento finale 2026-11-18T14:04:13Z UTC; registrazione 2026-11-18T14:04:24+00:00 UTC; evento pull_request.
- **Commit:** [a6c8d619b92f](https://github.com/gulinodesign-maker/EMT/commit/a6c8d619b92f8e2cd8b1d3d545c920914a38cdea); versione **1.0**; build **120**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo/Models/GPSRideManager.swift, Tests/verify_build120_gps_tolerance_slider.py.

<!-- EMT_RUN:44316978775:ATTEMPT:1 -->
### 2026-11-18T13:45:36Z — CI #428 · build-120-gps-adjustable-display-tolerance · tentativo 1

- **Esecuzione:** [GitHub Actions 44316978775](https://github.com/gulinodesign-maker/EMT/actions/runs/44316978775); avvio 2026-11-18T13:45:36Z UTC; aggiornamento finale 2026-11-18T13:53:36Z UTC; registrazione 2026-11-18T13:53:47+00:00 UTC; evento pull_request.
- **Commit:** [c551bae400f2](https://github.com/gulinodesign-maker/EMT/commit/c551bae400f28b5a510ce4d5f1b5ded01eb46aa4); versione **1.0**; build **120**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo/Models/GPSRideManager.swift, Tests/verify_build120_gps_tolerance_slider.py.

<!-- EMT_RUN:44310766612:ATTEMPT:1 -->
### 2026-11-18T13:08:58Z — CI #427 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 44310766612](https://github.com/gulinodesign-maker/EMT/actions/runs/44310766612); avvio 2026-11-18T13:08:58Z UTC; aggiornamento finale 2026-11-18T13:16:32Z UTC; registrazione 2026-11-18T13:16:44+00:00 UTC; evento push.
- **Commit:** [10b0d861a3e4](https://github.com/gulinodesign-maker/EMT/commit/10b0d861a3e4ea5b150d2f928f04670c8a7e2575); versione **1.0**; build **119**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Models/GPSRideManager.swift, STATO_PROGETTO.md, Tests/verify_battery_rail_range49.py, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build114_full_themes_swatches_trip.py, Tests/verify_build115_universal_vehicle_mode.py, Tests/verify_build116_manual_km_since_full.py, Tests/verify_build117_universal_bridge_arrows.py, Tests/verify_build118_gps_speed_latency.py, Tests/verify_build119_gps_recovery.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_gps_speed_build33.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_map_contour_build48.py, Tests/verify_map_fade_build47.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_trip_altitude.py, Tests/verify_version.py.

<!-- EMT_RUN:44309702703:ATTEMPT:1 -->
### 2026-11-18T13:02:33Z — CI #426 · fix-119-gps-speed-reliability · tentativo 1

- **Esecuzione:** [GitHub Actions 44309702703](https://github.com/gulinodesign-maker/EMT/actions/runs/44309702703); avvio 2026-11-18T13:02:33Z UTC; aggiornamento finale 2026-11-18T13:08:29Z UTC; registrazione 2026-11-18T13:08:42+00:00 UTC; evento pull_request.
- **Commit:** [f82e7fc872b3](https://github.com/gulinodesign-maker/EMT/commit/f82e7fc872b346fcaf8f2709e7f4322bd46b9370); versione **1.0**; build **119**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_battery_rail_range49.py, Tests/verify_cockpit.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_map_contour_build48.py, Tests/verify_map_fade_build47.py, Tests/verify_odo_reset_51.py, Tests/verify_trip_altitude.py.

<!-- EMT_RUN:44309405117:ATTEMPT:1 -->
### 2026-11-18T13:00:46Z — CI #425 · fix-119-gps-speed-reliability · tentativo 1

- **Esecuzione:** [GitHub Actions 44309405117](https://github.com/gulinodesign-maker/EMT/actions/runs/44309405117); avvio 2026-11-18T13:00:46Z UTC; aggiornamento finale 2026-11-18T13:01:15Z UTC; registrazione 2026-11-18T13:01:31+00:00 UTC; evento pull_request.
- **Commit:** [ebb8061177ec](https://github.com/gulinodesign-maker/EMT/commit/ebb8061177ecd3d2c89112fe5353843c78db9cb2); versione **1.0**; build **119**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:44304962555:ATTEMPT:1 -->
### 2026-11-18T12:32:51Z — CI #424 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 44304962555](https://github.com/gulinodesign-maker/EMT/actions/runs/44304962555); avvio 2026-11-18T12:32:51Z UTC; aggiornamento finale 2026-11-18T12:43:18Z UTC; registrazione 2026-11-18T12:43:30+00:00 UTC; evento push.
- **Commit:** [ca13bf092cce](https://github.com/gulinodesign-maker/EMT/commit/ca13bf092ccef09185b03c3e6fd79e44dd458061); versione **1.0**; build **118**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Models/GPSRideManager.swift, STATO_PROGETTO.md, Tests/verify_battery_rail_range49.py, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build114_full_themes_swatches_trip.py, Tests/verify_build115_universal_vehicle_mode.py, Tests/verify_build116_manual_km_since_full.py, Tests/verify_build117_universal_bridge_arrows.py, Tests/verify_build118_gps_speed_latency.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_gps_speed_build33.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_map_contour_build48.py, Tests/verify_map_fade_build47.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_trip_altitude.py, Tests/verify_version.py.

<!-- EMT_RUN:44303230022:ATTEMPT:1 -->
### 2026-11-18T12:22:02Z — CI #423 · build-118-gps-fresh-native-speed · tentativo 1

- **Esecuzione:** [GitHub Actions 44303230022](https://github.com/gulinodesign-maker/EMT/actions/runs/44303230022); avvio 2026-11-18T12:22:02Z UTC; aggiornamento finale 2026-11-18T12:32:16Z UTC; registrazione 2026-11-18T12:32:31+00:00 UTC; evento pull_request.
- **Commit:** [b69d9ad65a88](https://github.com/gulinodesign-maker/EMT/commit/b69d9ad65a88e126e0573decfc3112b9210315bc); versione **1.0**; build **118**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_battery_rail_range49.py, Tests/verify_cockpit.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_map_contour_build48.py, Tests/verify_map_fade_build47.py, Tests/verify_odo_reset_51.py, Tests/verify_speed_font_build53.py, Tests/verify_trip_altitude.py.

<!-- EMT_RUN:44303143363:ATTEMPT:1 -->
### 2026-11-18T12:21:29Z — CI #422 · build-118-gps-fresh-native-speed · tentativo 1

- **Esecuzione:** [GitHub Actions 44303143363](https://github.com/gulinodesign-maker/EMT/actions/runs/44303143363); avvio 2026-11-18T12:21:29Z UTC; aggiornamento finale 2026-11-18T12:22:04Z UTC; registrazione 2026-11-18T12:22:24+00:00 UTC; evento pull_request.
- **Commit:** [a14e21d73860](https://github.com/gulinodesign-maker/EMT/commit/a14e21d73860b8ae7a19f3eecda4a03482036688); versione **1.0**; build **118**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_battery_rail_range49.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_map_contour_build48.py, Tests/verify_map_fade_build47.py, Tests/verify_odo_reset_51.py, Tests/verify_speed_font_build53.py, Tests/verify_trip_altitude.py.

<!-- EMT_RUN:44302933084:ATTEMPT:1 -->
### 2026-11-18T12:20:11Z — CI #421 · build-118-gps-fresh-native-speed · tentativo 1

- **Esecuzione:** [GitHub Actions 44302933084](https://github.com/gulinodesign-maker/EMT/actions/runs/44302933084); avvio 2026-11-18T12:20:11Z UTC; aggiornamento finale 2026-11-18T12:20:45Z UTC; registrazione 2026-11-18T12:20:56+00:00 UTC; evento pull_request.
- **Commit:** [675b9ccfa207](https://github.com/gulinodesign-maker/EMT/commit/675b9ccfa207a97f5c1b943e3e6eaa1829c40245); versione **1.0**; build **118**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:44148874486:ATTEMPT:1 -->
### 2026-11-17T18:32:03Z — CI #420 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 44148874486](https://github.com/gulinodesign-maker/EMT/actions/runs/44148874486); avvio 2026-11-17T18:32:03Z UTC; aggiornamento finale 2026-11-17T18:36:41Z UTC; registrazione 2026-11-17T18:36:52+00:00 UTC; evento push.
- **Commit:** [4bbb29f3a41b](https://github.com/gulinodesign-maker/EMT/commit/4bbb29f3a41bed96406c8c1e9a983b738802017d); versione **1.0**; build **117**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, STATO_PROGETTO.md, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build114_full_themes_swatches_trip.py, Tests/verify_build115_universal_vehicle_mode.py, Tests/verify_build116_manual_km_since_full.py, Tests/verify_build117_universal_bridge_arrows.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:44148046580:ATTEMPT:1 -->
### 2026-11-17T18:27:33Z — CI #419 · build-117-universal-bridge-arrows · tentativo 1

- **Esecuzione:** [GitHub Actions 44148046580](https://github.com/gulinodesign-maker/EMT/actions/runs/44148046580); avvio 2026-11-17T18:27:33Z UTC; aggiornamento finale 2026-11-17T18:31:44Z UTC; registrazione 2026-11-17T18:31:55+00:00 UTC; evento pull_request.
- **Commit:** [232799b6ed86](https://github.com/gulinodesign-maker/EMT/commit/232799b6ed86774f7d097efea4b73add3cc6e35a); versione **1.0**; build **117**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_build86_single_kw_bridge.py.

<!-- EMT_RUN:44147863939:ATTEMPT:1 -->
### 2026-11-17T18:26:31Z — CI #418 · build-117-universal-bridge-arrows · tentativo 1

- **Esecuzione:** [GitHub Actions 44147863939](https://github.com/gulinodesign-maker/EMT/actions/runs/44147863939); avvio 2026-11-17T18:26:31Z UTC; aggiornamento finale 2026-11-17T18:27:07Z UTC; registrazione 2026-11-17T18:27:17+00:00 UTC; evento pull_request.
- **Commit:** [ec8d636b210b](https://github.com/gulinodesign-maker/EMT/commit/ec8d636b210b069c72a68b51fd45d09eb458824e); versione **1.0**; build **117**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_telemetry_dock_build62.py.

<!-- EMT_RUN:44125742653:ATTEMPT:1 -->
### 2026-11-17T16:26:14Z — CI #417 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 44125742653](https://github.com/gulinodesign-maker/EMT/actions/runs/44125742653); avvio 2026-11-17T16:26:14Z UTC; aggiornamento finale 2026-11-17T16:30:14Z UTC; registrazione 2026-11-17T16:30:26+00:00 UTC; evento push.
- **Commit:** [46dbd8ca9c09](https://github.com/gulinodesign-maker/EMT/commit/46dbd8ca9c0962aedb877c39f5d5fc9b57408903); versione **1.0**; build **116**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Models/GPSRideManager.swift, Ecojumbo/Views/OtherViews.swift, STATO_PROGETTO.md, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build114_full_themes_swatches_trip.py, Tests/verify_build115_universal_vehicle_mode.py, Tests/verify_build116_manual_km_since_full.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:44120862792:ATTEMPT:1 -->
### 2026-11-17T16:00:48Z — CI #416 · build-116-edit-distance-since-full · tentativo 1

- **Esecuzione:** [GitHub Actions 44120862792](https://github.com/gulinodesign-maker/EMT/actions/runs/44120862792); avvio 2026-11-17T16:00:48Z UTC; aggiornamento finale 2026-11-17T16:11:45Z UTC; registrazione 2026-11-17T16:11:55+00:00 UTC; evento pull_request.
- **Commit:** [f410d47d9a0f](https://github.com/gulinodesign-maker/EMT/commit/f410d47d9a0f0701e32a7db45a97fd40fcc1c26e); versione **1.0**; build **116**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py.

<!-- EMT_RUN:44114267628:ATTEMPT:1 -->
### 2026-11-17T15:26:00Z — CI #415 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 44114267628](https://github.com/gulinodesign-maker/EMT/actions/runs/44114267628); avvio 2026-11-17T15:26:00Z UTC; aggiornamento finale 2026-11-17T15:31:20Z UTC; registrazione 2026-11-17T15:31:31+00:00 UTC; evento push.
- **Commit:** [488f66b8ad09](https://github.com/gulinodesign-maker/EMT/commit/488f66b8ad0959c9b63383d3af3a1a768b0ba46f); versione **1.0**; build **115**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Models/GPSRideManager.swift, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/EcojumboRootView.swift, Ecojumbo/Views/OtherViews.swift, STATO_PROGETTO.md, Tests/verify_battery_rail_range49.py, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build114_full_themes_swatches_trip.py, Tests/verify_build115_universal_vehicle_mode.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_gps_speed_build33.py, Tests/verify_landscape_geometry.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_map_contour_build48.py, Tests/verify_map_fade_build47.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_trip_altitude.py, Tests/verify_version.py.

<!-- EMT_RUN:44113236503:ATTEMPT:1 -->
### 2026-11-17T15:20:41Z — CI #414 · build-115-universal-vehicle-mode-fuel-average-speed · tentativo 1

- **Esecuzione:** [GitHub Actions 44113236503](https://github.com/gulinodesign-maker/EMT/actions/runs/44113236503); avvio 2026-11-17T15:20:41Z UTC; aggiornamento finale 2026-11-17T15:25:33Z UTC; registrazione 2026-11-17T15:25:46+00:00 UTC; evento pull_request.
- **Commit:** [dcf4ac206273](https://github.com/gulinodesign-maker/EMT/commit/dcf4ac206273d448ee27d9c64143a358bb1b5cad); versione **1.0**; build **115**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_cockpit.py.

<!-- EMT_RUN:44113033570:ATTEMPT:1 -->
### 2026-11-17T15:19:40Z — CI #413 · build-115-universal-vehicle-mode-fuel-average-speed · tentativo 1

- **Esecuzione:** [GitHub Actions 44113033570](https://github.com/gulinodesign-maker/EMT/actions/runs/44113033570); avvio 2026-11-17T15:19:40Z UTC; aggiornamento finale 2026-11-17T15:20:29Z UTC; registrazione 2026-11-17T15:20:42+00:00 UTC; evento pull_request.
- **Commit:** [271d47faa3ef](https://github.com/gulinodesign-maker/EMT/commit/271d47faa3efce73e9ee977aa9c7fbd5609d838d); versione **1.0**; build **115**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_odo_reset_51.py, Tests/verify_trip_altitude.py.

<!-- EMT_RUN:44112909047:ATTEMPT:1 -->
### 2026-11-17T15:19:01Z — CI #412 · build-115-universal-vehicle-mode-fuel-average-speed · tentativo 1

- **Esecuzione:** [GitHub Actions 44112909047](https://github.com/gulinodesign-maker/EMT/actions/runs/44112909047); avvio 2026-11-17T15:19:01Z UTC; aggiornamento finale 2026-11-17T15:19:52Z UTC; registrazione 2026-11-17T15:20:03+00:00 UTC; evento pull_request.
- **Commit:** [77facda4fd3f](https://github.com/gulinodesign-maker/EMT/commit/77facda4fd3fd405943cb4fd8f5f93ee5b2e285e); versione **1.0**; build **115**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_cockpit.py.

<!-- EMT_RUN:44112661555:ATTEMPT:1 -->
### 2026-11-17T15:17:44Z — CI #411 · build-115-universal-vehicle-mode-fuel-average-speed · tentativo 1

- **Esecuzione:** [GitHub Actions 44112661555](https://github.com/gulinodesign-maker/EMT/actions/runs/44112661555); avvio 2026-11-17T15:17:44Z UTC; aggiornamento finale 2026-11-17T15:18:12Z UTC; registrazione 2026-11-17T15:18:24+00:00 UTC; evento pull_request.
- **Commit:** [1ad042beca9c](https://github.com/gulinodesign-maker/EMT/commit/1ad042beca9c9d6b89ac071d0c19ebdcac6e0e21); versione **1.0**; build **115**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_landscape_geometry.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_map_contour_build48.py, Tests/verify_map_fade_build47.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_trip_altitude.py.

<!-- EMT_RUN:44112550837:ATTEMPT:1 -->
### 2026-11-17T15:17:08Z — CI #410 · build-115-universal-vehicle-mode-fuel-average-speed · tentativo 1

- **Esecuzione:** [GitHub Actions 44112550837](https://github.com/gulinodesign-maker/EMT/actions/runs/44112550837); avvio 2026-11-17T15:17:08Z UTC; aggiornamento finale 2026-11-17T15:17:39Z UTC; registrazione 2026-11-17T15:17:52+00:00 UTC; evento pull_request.
- **Commit:** [336fead6b256](https://github.com/gulinodesign-maker/EMT/commit/336fead6b256d3d9296a78030e315836076c9a2c); versione **1.0**; build **115**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_battery_rail_range49.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_cockpit.py, Tests/verify_gps_speed_build33.py.

<!-- EMT_RUN:44112049702:ATTEMPT:1 -->
### 2026-11-17T15:14:34Z — CI #409 · build-115-universal-vehicle-mode-fuel-average-speed · tentativo 1

- **Esecuzione:** [GitHub Actions 44112049702](https://github.com/gulinodesign-maker/EMT/actions/runs/44112049702); avvio 2026-11-17T15:14:34Z UTC; aggiornamento finale 2026-11-17T15:15:32Z UTC; registrazione 2026-11-17T15:15:44+00:00 UTC; evento pull_request.
- **Commit:** [9fe7a0339b1a](https://github.com/gulinodesign-maker/EMT/commit/9fe7a0339b1a6bfac85cc82af82f08fbd4786ea3); versione **1.0**; build **115**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:44099052114:ATTEMPT:1 -->
### 2026-11-17T14:03:54Z — CI #408 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 44099052114](https://github.com/gulinodesign-maker/EMT/actions/runs/44099052114); avvio 2026-11-17T14:03:54Z UTC; aggiornamento finale 2026-11-17T14:09:03Z UTC; registrazione 2026-11-17T14:09:13+00:00 UTC; evento push.
- **Commit:** [c65b3c7b33e7](https://github.com/gulinodesign-maker/EMT/commit/c65b3c7b33e7676eeb9232a042315d7199bc3e26); versione **1.0**; build **114**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Models/GPSRideManager.swift, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/CockpitTabs.swift, STATO_PROGETTO.md, Tests/verify_battery_rail_range49.py, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build114_full_themes_swatches_trip.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_landscape_geometry.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:44098473864:ATTEMPT:1 -->
### 2026-11-17T14:00:38Z — CI #407 · build-114-ferrari-cupra-palettes-saved-swatches-trip-average · tentativo 1

- **Esecuzione:** [GitHub Actions 44098473864](https://github.com/gulinodesign-maker/EMT/actions/runs/44098473864); avvio 2026-11-17T14:00:38Z UTC; aggiornamento finale 2026-11-17T14:03:16Z UTC; registrazione 2026-11-17T14:03:27+00:00 UTC; evento pull_request.
- **Commit:** [80d1b655fd64](https://github.com/gulinodesign-maker/EMT/commit/80d1b655fd6450d21172f6f0d9d72b15881027b8); versione **1.0**; build **114**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_battery_rail_range49.py, Tests/verify_custom_themes_build63.py.

<!-- EMT_RUN:44098120759:ATTEMPT:1 -->
### 2026-11-17T13:58:35Z — CI #406 · build-114-ferrari-cupra-palettes-saved-swatches-trip-average · tentativo 1

- **Esecuzione:** [GitHub Actions 44098120759](https://github.com/gulinodesign-maker/EMT/actions/runs/44098120759); avvio 2026-11-17T13:58:35Z UTC; aggiornamento finale 2026-11-17T13:59:42Z UTC; registrazione 2026-11-17T13:59:53+00:00 UTC; evento pull_request.
- **Commit:** [d224d60b0dc8](https://github.com/gulinodesign-maker/EMT/commit/d224d60b0dc87defd6d3798a2e27f1a1642b0ec7); versione **1.0**; build **114**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_custom_themes_build63.py, Tests/verify_landscape_geometry.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py.

<!-- EMT_RUN:44097889341:ATTEMPT:1 -->
### 2026-11-17T13:57:11Z — CI #405 · build-114-ferrari-cupra-palettes-saved-swatches-trip-average · tentativo 1

- **Esecuzione:** [GitHub Actions 44097889341](https://github.com/gulinodesign-maker/EMT/actions/runs/44097889341); avvio 2026-11-17T13:57:11Z UTC; aggiornamento finale 2026-11-17T13:57:48Z UTC; registrazione 2026-11-17T13:57:57+00:00 UTC; evento pull_request.
- **Commit:** [7ebdd5242b17](https://github.com/gulinodesign-maker/EMT/commit/7ebdd5242b177f7c8cb407ef12738005c27acd72); versione **1.0**; build **114**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py.

<!-- EMT_RUN:44090761340:ATTEMPT:1 -->
### 2026-11-17T13:14:33Z — CI #404 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 44090761340](https://github.com/gulinodesign-maker/EMT/actions/runs/44090761340); avvio 2026-11-17T13:14:33Z UTC; aggiornamento finale 2026-11-17T13:18:51Z UTC; registrazione 2026-11-17T13:19:03+00:00 UTC; evento push.
- **Commit:** [cc06d0b20fca](https://github.com/gulinodesign-maker/EMT/commit/cc06d0b20fca7e01778f65442a5a0d14d57523ea); versione **1.0**; build **113**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Assets.xcassets/AutoAlfaRomeo.imageset/logo.svg, Ecojumbo/Assets.xcassets/AutoBMW.imageset/logo.svg, Ecojumbo/Assets.xcassets/AutoCupra.imageset/logo.svg, Ecojumbo/Assets.xcassets/AutoFerrari.imageset/logo.svg, Ecojumbo/Assets.xcassets/AutoLamborghini.imageset/logo.svg, Ecojumbo/Assets.xcassets/AutoMercedes.imageset/logo.svg, Ecojumbo/EcojumboApp.swift, Ecojumbo/Info.plist, Ecojumbo/Models/EcoMusicManager.swift, Ecojumbo/Views/CockpitTabs.swift, Ecojumbo/Views/EcoMusicCockpitPanel.swift, Ecojumbo/Views/EcojumboRootView.swift, Ecojumbo/Views/OtherViews.swift, STATO_PROGETTO.md, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build113_apple_only_emblems_json.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py, docs/LOGHI_AUTOMOTIVE.md.

<!-- EMT_RUN:44090172121:ATTEMPT:1 -->
### 2026-11-17T13:11:01Z — CI #403 · build-113-original-automotive-emblems-apple-only · tentativo 1

- **Esecuzione:** [GitHub Actions 44090172121](https://github.com/gulinodesign-maker/EMT/actions/runs/44090172121); avvio 2026-11-17T13:11:01Z UTC; aggiornamento finale 2026-11-17T13:14:06Z UTC; registrazione 2026-11-17T13:14:16+00:00 UTC; evento pull_request.
- **Commit:** [8e8030b262f5](https://github.com/gulinodesign-maker/EMT/commit/8e8030b262f5bfebf43dfa5d819b954eba123a86); versione **1.0**; build **113**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_build113_apple_only_emblems_json.py.

<!-- EMT_RUN:44089921466:ATTEMPT:1 -->
### 2026-11-17T13:09:30Z — CI #402 · build-113-original-automotive-emblems-apple-only · tentativo 1

- **Esecuzione:** [GitHub Actions 44089921466](https://github.com/gulinodesign-maker/EMT/actions/runs/44089921466); avvio 2026-11-17T13:09:30Z UTC; aggiornamento finale 2026-11-17T13:09:58Z UTC; registrazione 2026-11-17T13:10:10+00:00 UTC; evento pull_request.
- **Commit:** [ddc1b213b920](https://github.com/gulinodesign-maker/EMT/commit/ddc1b213b92018a5ada66576545ab60f799cf6e7); versione **1.0**; build **113**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** STATO_PROGETTO.md.

<!-- EMT_RUN:44078813505:ATTEMPT:1 -->
### 2026-11-17T11:58:33Z — CI #401 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 44078813505](https://github.com/gulinodesign-maker/EMT/actions/runs/44078813505); avvio 2026-11-17T11:58:33Z UTC; aggiornamento finale 2026-11-17T12:05:06Z UTC; registrazione 2026-11-17T12:05:16+00:00 UTC; evento push.
- **Commit:** [e015882c0a10](https://github.com/gulinodesign-maker/EMT/commit/e015882c0a1015ae245f8553b4469243256c0f5c); versione **1.0**; build **112**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** .github/workflows/ios-build.yml, Ecojumbo/Views/CockpitTabs.swift, STATO_PROGETTO.md, Tests/verify_build109_cockpit_return_kit_tap.py.

<!-- EMT_RUN:44077270276:ATTEMPT:1 -->
### 2026-11-17T11:48:08Z — CI #400 · build-112-release-typecheck-fix · tentativo 1

- **Esecuzione:** [GitHub Actions 44077270276](https://github.com/gulinodesign-maker/EMT/actions/runs/44077270276); avvio 2026-11-17T11:48:08Z UTC; aggiornamento finale 2026-11-17T11:57:57Z UTC; registrazione 2026-11-17T11:58:08+00:00 UTC; evento pull_request.
- **Commit:** [e436b8e01865](https://github.com/gulinodesign-maker/EMT/commit/e436b8e01865791e35013821e3d1787adb3cd8bd); versione **1.0**; build **112**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_build109_cockpit_return_kit_tap.py.

<!-- EMT_RUN:44076409695:ATTEMPT:1 -->
### 2026-11-17T11:42:22Z — CI #398 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 44076409695](https://github.com/gulinodesign-maker/EMT/actions/runs/44076409695); avvio 2026-11-17T11:42:22Z UTC; aggiornamento finale 2026-11-17T11:47:46Z UTC; registrazione 2026-11-17T11:47:53+00:00 UTC; evento push.
- **Commit:** [ffc6ac43c0e3](https://github.com/gulinodesign-maker/EMT/commit/ffc6ac43c0e3738428403a3e8a98faad818a0b3a); versione **1.0**; build **112**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Assets.xcassets/AutoAlfaRomeo.imageset/Contents.json, Ecojumbo/Assets.xcassets/AutoAlfaRomeo.imageset/logo.svg, Ecojumbo/Assets.xcassets/AutoBMW.imageset/Contents.json, Ecojumbo/Assets.xcassets/AutoBMW.imageset/logo.svg, Ecojumbo/Assets.xcassets/AutoCupra.imageset/Contents.json, Ecojumbo/Assets.xcassets/AutoCupra.imageset/logo.svg, Ecojumbo/Assets.xcassets/AutoFerrari.imageset/Contents.json, Ecojumbo/Assets.xcassets/AutoFerrari.imageset/logo.svg, Ecojumbo/Assets.xcassets/AutoLamborghini.imageset/Contents.json, Ecojumbo/Assets.xcassets/AutoLamborghini.imageset/logo.svg, Ecojumbo/Assets.xcassets/AutoMercedes.imageset/Contents.json, Ecojumbo/Assets.xcassets/AutoMercedes.imageset/logo.svg, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/CockpitTabs.swift, STATO_PROGETTO.md, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build112_auto_themes_transfer.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py, docs/LOGHI_AUTOMOTIVE.md.

<!-- EMT_RUN:44077074558:ATTEMPT:1 -->
### 2026-11-17T11:46:49Z — CI #399 · build-112-release-typecheck-fix · tentativo 1

- **Esecuzione:** [GitHub Actions 44077074558](https://github.com/gulinodesign-maker/EMT/actions/runs/44077074558); avvio 2026-11-17T11:46:49Z UTC; aggiornamento finale 2026-11-17T11:47:21Z UTC; registrazione 2026-11-17T11:47:29+00:00 UTC; evento pull_request.
- **Commit:** [7d17da30aae3](https://github.com/gulinodesign-maker/EMT/commit/7d17da30aae318b5eb6fd60fc0b7801dfd0e6e48); versione **1.0**; build **112**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** .github/workflows/ios-build.yml.

<!-- EMT_RUN:44075754751:ATTEMPT:1 -->
### 2026-11-17T11:37:54Z — CI #397 · build-112-automotive-brands-theme-json · tentativo 1

- **Esecuzione:** [GitHub Actions 44075754751](https://github.com/gulinodesign-maker/EMT/actions/runs/44075754751); avvio 2026-11-17T11:37:54Z UTC; aggiornamento finale 2026-11-17T11:41:51Z UTC; registrazione 2026-11-17T11:42:05+00:00 UTC; evento pull_request.
- **Commit:** [8d4e8a5220da](https://github.com/gulinodesign-maker/EMT/commit/8d4e8a5220dad432caa69d835690d5567ddd0d2d); versione **1.0**; build **112**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_build68_gradient_layout.py, Tests/verify_build91_top_bottom_fades.py.

<!-- EMT_RUN:44075520942:ATTEMPT:1 -->
### 2026-11-17T11:36:16Z — CI #396 · build-112-automotive-brands-theme-json · tentativo 1

- **Esecuzione:** [GitHub Actions 44075520942](https://github.com/gulinodesign-maker/EMT/actions/runs/44075520942); avvio 2026-11-17T11:36:16Z UTC; aggiornamento finale 2026-11-17T11:36:55Z UTC; registrazione 2026-11-17T11:37:06+00:00 UTC; evento pull_request.
- **Commit:** [b110a7aed6f3](https://github.com/gulinodesign-maker/EMT/commit/b110a7aed6f3b98c30a9ecfae9c2abe221daf1c4); versione **1.0**; build **112**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_version.py.

<!-- EMT_RUN:44071204551:ATTEMPT:1 -->
### 2026-11-17T11:07:59Z — CI #395 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 44071204551](https://github.com/gulinodesign-maker/EMT/actions/runs/44071204551); avvio 2026-11-17T11:07:59Z UTC; aggiornamento finale 2026-11-17T11:10:08Z UTC; registrazione 2026-11-17T11:10:18+00:00 UTC; evento push.
- **Commit:** [4a9f41cbc4bf](https://github.com/gulinodesign-maker/EMT/commit/4a9f41cbc4bfaa32b7c4f822f34490a367bcdd75); versione **1.0**; build **111**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/CockpitTabs.swift, STATO_PROGETTO.md, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build111_cockpit_altitude.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:44070468200:ATTEMPT:1 -->
### 2026-11-17T11:03:18Z — CI #394 · build-111-cockpit-altimetry-ring-icons · tentativo 1

- **Esecuzione:** [GitHub Actions 44070468200](https://github.com/gulinodesign-maker/EMT/actions/runs/44070468200); avvio 2026-11-17T11:03:18Z UTC; aggiornamento finale 2026-11-17T11:07:33Z UTC; registrazione 2026-11-17T11:07:43+00:00 UTC; evento pull_request.
- **Commit:** [70851c67eb01](https://github.com/gulinodesign-maker/EMT/commit/70851c67eb011c79f9ffc9778a3c1890bf8ed4ef); versione **1.0**; build **111**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build65_ui.py, Tests/verify_custom_themes_build64.py, Tests/verify_secondary_telemetry50.py.

<!-- EMT_RUN:44070206276:ATTEMPT:1 -->
### 2026-11-17T11:01:36Z — CI #393 · build-111-cockpit-altimetry-ring-icons · tentativo 1

- **Esecuzione:** [GitHub Actions 44070206276](https://github.com/gulinodesign-maker/EMT/actions/runs/44070206276); avvio 2026-11-17T11:01:36Z UTC; aggiornamento finale 2026-11-17T11:02:25Z UTC; registrazione 2026-11-17T11:02:36+00:00 UTC; evento pull_request.
- **Commit:** [613ca3cca367](https://github.com/gulinodesign-maker/EMT/commit/613ca3cca3672c82a9d3ace8650d49b5fcb6a8d6); versione **1.0**; build **111**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build111_cockpit_altitude.py, Tests/verify_version.py.

<!-- EMT_RUN:44066386089:ATTEMPT:1 -->
### 2026-11-17T10:36:26Z — CI #392 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 44066386089](https://github.com/gulinodesign-maker/EMT/actions/runs/44066386089); avvio 2026-11-17T10:36:26Z UTC; aggiornamento finale 2026-11-17T10:38:30Z UTC; registrazione 2026-11-17T10:38:41+00:00 UTC; evento push.
- **Commit:** [0d1e38e83ecf](https://github.com/gulinodesign-maker/EMT/commit/0d1e38e83ecf6a8d06a82e4f8152f74765e0209a); versione **1.0**; build **110**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Models/GPSRideManager.swift, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/CockpitTabs.swift, STATO_PROGETTO.md, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:44065557604:ATTEMPT:1 -->
### 2026-11-17T10:31:08Z — CI #391 · build-109-inner-ring-per-element-glow-inertia · tentativo 1

- **Esecuzione:** [GitHub Actions 44065557604](https://github.com/gulinodesign-maker/EMT/actions/runs/44065557604); avvio 2026-11-17T10:31:08Z UTC; aggiornamento finale 2026-11-17T10:35:20Z UTC; registrazione 2026-11-17T10:35:34+00:00 UTC; evento pull_request.
- **Commit:** [24a1d864defd](https://github.com/gulinodesign-maker/EMT/commit/24a1d864defd1660c4cea5524cc0098687eec455); versione **1.0**; build **110**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_build98_inapp_music.py.

<!-- EMT_RUN:44065399443:ATTEMPT:1 -->
### 2026-11-17T10:30:10Z — CI #390 · build-109-inner-ring-per-element-glow-inertia · tentativo 1

- **Esecuzione:** [GitHub Actions 44065399443](https://github.com/gulinodesign-maker/EMT/actions/runs/44065399443); avvio 2026-11-17T10:30:10Z UTC; aggiornamento finale 2026-11-17T10:30:33Z UTC; registrazione 2026-11-17T10:30:53+00:00 UTC; evento pull_request.
- **Commit:** [28c9f351b220](https://github.com/gulinodesign-maker/EMT/commit/28c9f351b2209a4625ffe9ba8111f7eded8b9b11); versione **1.0**; build **110**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:44065333804:ATTEMPT:1 -->
### 2026-11-17T10:29:45Z — CI #389 · build-109-inner-ring-per-element-glow-inertia · tentativo 1

- **Esecuzione:** [GitHub Actions 44065333804](https://github.com/gulinodesign-maker/EMT/actions/runs/44065333804); avvio 2026-11-17T10:29:45Z UTC; aggiornamento finale 2026-11-17T10:30:24Z UTC; registrazione 2026-11-17T10:30:33+00:00 UTC; evento pull_request.
- **Commit:** [48859bda554f](https://github.com/gulinodesign-maker/EMT/commit/48859bda554f3e77d78cfde76c0513dea3c095ec); versione **1.0**; build **110**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py.

<!-- EMT_RUN:44065278595:ATTEMPT:1 -->
### 2026-11-17T10:29:22Z — CI #388 · build-109-inner-ring-per-element-glow-inertia · tentativo 1

- **Esecuzione:** [GitHub Actions 44065278595](https://github.com/gulinodesign-maker/EMT/actions/runs/44065278595); avvio 2026-11-17T10:29:22Z UTC; aggiornamento finale 2026-11-17T10:29:57Z UTC; registrazione 2026-11-17T10:30:07+00:00 UTC; evento pull_request.
- **Commit:** [72ad2a44e3cf](https://github.com/gulinodesign-maker/EMT/commit/72ad2a44e3cf8022ebd66c027c631964cf351162); versione **1.0**; build **110**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py.

<!-- EMT_RUN:44065228495:ATTEMPT:1 -->
### 2026-11-17T10:29:01Z — CI #387 · build-109-inner-ring-per-element-glow-inertia · tentativo 1

- **Esecuzione:** [GitHub Actions 44065228495](https://github.com/gulinodesign-maker/EMT/actions/runs/44065228495); avvio 2026-11-17T10:29:01Z UTC; aggiornamento finale 2026-11-17T10:29:33Z UTC; registrazione 2026-11-17T10:29:43+00:00 UTC; evento pull_request.
- **Commit:** [200d2eea8351](https://github.com/gulinodesign-maker/EMT/commit/200d2eea835163b5935e221b8d41f57e7c684dfc); versione **1.0**; build **110**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py.

<!-- EMT_RUN:44065171424:ATTEMPT:1 -->
### 2026-11-17T10:28:38Z — CI #386 · build-109-inner-ring-per-element-glow-inertia · tentativo 1

- **Esecuzione:** [GitHub Actions 44065171424](https://github.com/gulinodesign-maker/EMT/actions/runs/44065171424); avvio 2026-11-17T10:28:38Z UTC; aggiornamento finale 2026-11-17T10:29:22Z UTC; registrazione 2026-11-17T10:29:32+00:00 UTC; evento pull_request.
- **Commit:** [c1f40c547798](https://github.com/gulinodesign-maker/EMT/commit/c1f40c547798c50daa5204c1a1b83df6ecf2108e); versione **1.0**; build **110**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build109_inner_ring_glow_inertia.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py.

<!-- EMT_RUN:44065120786:ATTEMPT:1 -->
### 2026-11-17T10:28:17Z — CI #385 · build-109-inner-ring-per-element-glow-inertia · tentativo 1

- **Esecuzione:** [GitHub Actions 44065120786](https://github.com/gulinodesign-maker/EMT/actions/runs/44065120786); avvio 2026-11-17T10:28:17Z UTC; aggiornamento finale 2026-11-17T10:29:02Z UTC; registrazione 2026-11-17T10:29:17+00:00 UTC; evento pull_request.
- **Commit:** [e5f220f60225](https://github.com/gulinodesign-maker/EMT/commit/e5f220f60225185c035d66a57e1c93c5b5d87f1d); versione **1.0**; build **110**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py.

<!-- EMT_RUN:44065057813:ATTEMPT:1 -->
### 2026-11-17T10:27:51Z — CI #384 · build-109-inner-ring-per-element-glow-inertia · tentativo 1

- **Esecuzione:** [GitHub Actions 44065057813](https://github.com/gulinodesign-maker/EMT/actions/runs/44065057813); avvio 2026-11-17T10:27:51Z UTC; aggiornamento finale 2026-11-17T10:28:36Z UTC; registrazione 2026-11-17T10:28:46+00:00 UTC; evento pull_request.
- **Commit:** [bcd2eb120ef8](https://github.com/gulinodesign-maker/EMT/commit/bcd2eb120ef89d484efc6603b98d0e535a916a50); versione **1.0**; build **110**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** BUILD_HISTORY.md, Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitTabs.swift, Ecojumbo/Views/EcojumboRootView.swift, STATO_PROGETTO.md, Tests/verify_build109_cockpit_return_kit_tap.py.

<!-- EMT_RUN:44064136282:ATTEMPT:1 -->
### 2026-11-17T10:21:52Z — CI #383 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 44064136282](https://github.com/gulinodesign-maker/EMT/actions/runs/44064136282); avvio 2026-11-17T10:21:52Z UTC; aggiornamento finale 2026-11-17T10:25:28Z UTC; registrazione 2026-11-17T10:25:39+00:00 UTC; evento push.
- **Commit:** [c23833251554](https://github.com/gulinodesign-maker/EMT/commit/c23833251554db875cffbabf1d79cc50170482f0); versione **1.0**; build **109**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitTabs.swift, Ecojumbo/Views/EcojumboRootView.swift, STATO_PROGETTO.md, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:44063715813:ATTEMPT:1 -->
### 2026-11-17T10:19:12Z — CI #382 · build-109-inner-ring-per-element-glow-inertia · tentativo 1

- **Esecuzione:** [GitHub Actions 44063715813](https://github.com/gulinodesign-maker/EMT/actions/runs/44063715813); avvio 2026-11-17T10:19:12Z UTC; aggiornamento finale 2026-11-17T10:21:46Z UTC; registrazione 2026-11-17T10:21:57+00:00 UTC; evento pull_request.
- **Commit:** [4bb0d2851942](https://github.com/gulinodesign-maker/EMT/commit/4bb0d2851942fa836ae5a4307488ffec6a191f7f); versione **1.0**; build **109**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **fase riuscita, workflow complessivo failure**; Test protocollo JK Bluetooth (sola lettura): **fase riuscita, workflow complessivo failure**; Test barre dinamiche: **fase riuscita, workflow complessivo failure**.
- **Compilazione simulatore:** **FAILURE**.
- **Errori rilevati:** Compila app per simulatore iOS (senza firma Apple). Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build73_settings_glow_speed.py.

<!-- EMT_RUN:44063333631:ATTEMPT:1 -->
### 2026-11-17T10:16:44Z — CI #379 · build-109-cockpit-icon-kit-one-tap · tentativo 1

- **Esecuzione:** [GitHub Actions 44063333631](https://github.com/gulinodesign-maker/EMT/actions/runs/44063333631); avvio 2026-11-17T10:16:44Z UTC; aggiornamento finale 2026-11-17T10:21:28Z UTC; registrazione 2026-11-17T10:21:37+00:00 UTC; evento pull_request.
- **Commit:** [001e76b69c27](https://github.com/gulinodesign-maker/EMT/commit/001e76b69c279fa546703d9fb3297999b28ef1d9); versione **1.0**; build **109**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_build98_inapp_music.py.

<!-- EMT_RUN:44063597034:ATTEMPT:1 -->
### 2026-11-17T10:18:25Z — CI #381 · build-109-inner-ring-per-element-glow-inertia · tentativo 1

- **Esecuzione:** [GitHub Actions 44063597034](https://github.com/gulinodesign-maker/EMT/actions/runs/44063597034); avvio 2026-11-17T10:18:25Z UTC; aggiornamento finale 2026-11-17T10:18:52Z UTC; registrazione 2026-11-17T10:19:02+00:00 UTC; evento pull_request.
- **Commit:** [465486dbec80](https://github.com/gulinodesign-maker/EMT/commit/465486dbec80d7b2b5c9c67b7c27d8a1777cd71d); versione **1.0**; build **109**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build101_daynight_theme_cleanup.py.

<!-- EMT_RUN:44063406785:ATTEMPT:1 -->
### 2026-11-17T10:17:12Z — CI #380 · build-109-inner-ring-per-element-glow-inertia · tentativo 1

- **Esecuzione:** [GitHub Actions 44063406785](https://github.com/gulinodesign-maker/EMT/actions/runs/44063406785); avvio 2026-11-17T10:17:12Z UTC; aggiornamento finale 2026-11-17T10:17:48Z UTC; registrazione 2026-11-17T10:17:56+00:00 UTC; evento pull_request.
- **Commit:** [3ec5d47cf6ce](https://github.com/gulinodesign-maker/EMT/commit/3ec5d47cf6ce6f09a52407338b82f6620e8adcfe); versione **1.0**; build **109**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py.

<!-- EMT_RUN:44063265756:ATTEMPT:1 -->
### 2026-11-17T10:16:17Z — CI #378 · build-109-inner-ring-per-element-glow-inertia · tentativo 1

- **Esecuzione:** [GitHub Actions 44063265756](https://github.com/gulinodesign-maker/EMT/actions/runs/44063265756); avvio 2026-11-17T10:16:17Z UTC; aggiornamento finale 2026-11-17T10:16:49Z UTC; registrazione 2026-11-17T10:16:58+00:00 UTC; evento pull_request.
- **Commit:** [f72e612a1c0d](https://github.com/gulinodesign-maker/EMT/commit/f72e612a1c0d947d66a2e14e7cdb2b31a4b64384); versione **1.0**; build **109**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_custom_themes_build64.py.

<!-- EMT_RUN:44063135207:ATTEMPT:1 -->
### 2026-11-17T10:15:29Z — CI #377 · build-109-cockpit-icon-kit-one-tap · tentativo 1

- **Esecuzione:** [GitHub Actions 44063135207](https://github.com/gulinodesign-maker/EMT/actions/runs/44063135207); avvio 2026-11-17T10:15:29Z UTC; aggiornamento finale 2026-11-17T10:16:08Z UTC; registrazione 2026-11-17T10:16:18+00:00 UTC; evento pull_request.
- **Commit:** [794436c4f851](https://github.com/gulinodesign-maker/EMT/commit/794436c4f85131464a80403d730df9480ea6726a); versione **1.0**; build **109**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitTabs.swift, Ecojumbo/Views/EcojumboRootView.swift, STATO_PROGETTO.md, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build109_cockpit_return_kit_tap.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:44063112804:ATTEMPT:1 -->
### 2026-11-17T10:15:22Z — CI #376 · build-109-inner-ring-per-element-glow-inertia · tentativo 1

- **Esecuzione:** [GitHub Actions 44063112804](https://github.com/gulinodesign-maker/EMT/actions/runs/44063112804); avvio 2026-11-17T10:15:22Z UTC; aggiornamento finale 2026-11-17T10:15:52Z UTC; registrazione 2026-11-17T10:16:08+00:00 UTC; evento pull_request.
- **Commit:** [d842b7050453](https://github.com/gulinodesign-maker/EMT/commit/d842b7050453b953b3be7e10f84267fe2482d196); versione **1.0**; build **109**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build74_speed_phases_neon.py.

<!-- EMT_RUN:44062974792:ATTEMPT:1 -->
### 2026-11-17T10:14:29Z — CI #375 · build-109-inner-ring-per-element-glow-inertia · tentativo 1

- **Esecuzione:** [GitHub Actions 44062974792](https://github.com/gulinodesign-maker/EMT/actions/runs/44062974792); avvio 2026-11-17T10:14:29Z UTC; aggiornamento finale 2026-11-17T10:14:53Z UTC; registrazione 2026-11-17T10:15:04+00:00 UTC; evento pull_request.
- **Commit:** [89c0bb1d42b2](https://github.com/gulinodesign-maker/EMT/commit/89c0bb1d42b21f2f007586fd37fd64ddcc9bd2a4); versione **1.0**; build **109**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build95_map_concentric.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build64.py, Tests/verify_odo_reset_51.py, Tests/verify_speed_font_build53.py.

<!-- EMT_RUN:44062899428:ATTEMPT:1 -->
### 2026-11-17T10:14:02Z — CI #374 · build-109-inner-ring-per-element-glow-inertia · tentativo 1

- **Esecuzione:** [GitHub Actions 44062899428](https://github.com/gulinodesign-maker/EMT/actions/runs/44062899428); avvio 2026-11-17T10:14:02Z UTC; aggiornamento finale 2026-11-17T10:14:27Z UTC; registrazione 2026-11-17T10:14:42+00:00 UTC; evento pull_request.
- **Commit:** [a5407d018017](https://github.com/gulinodesign-maker/EMT/commit/a5407d01801702419f1f41eb3dfff2e2be4040ee); versione **1.0**; build **109**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build65_ui.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py.

<!-- EMT_RUN:44062621039:ATTEMPT:1 -->
### 2026-11-17T10:12:16Z — CI #373 · build-109-inner-ring-per-element-glow-inertia · tentativo 1

- **Esecuzione:** [GitHub Actions 44062621039](https://github.com/gulinodesign-maker/EMT/actions/runs/44062621039); avvio 2026-11-17T10:12:16Z UTC; aggiornamento finale 2026-11-17T10:13:01Z UTC; registrazione 2026-11-17T10:13:17+00:00 UTC; evento pull_request.
- **Commit:** [29bb32f91edc](https://github.com/gulinodesign-maker/EMT/commit/29bb32f91edc55689f6c40b952680df5fb84fc26); versione **1.0**; build **109**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Ecojumbo/Views/CockpitTabs.swift.

<!-- EMT_RUN:44062503254:ATTEMPT:1 -->
### 2026-11-17T10:11:31Z — CI #372 · build-109-inner-ring-per-element-glow-inertia · tentativo 1

- **Esecuzione:** [GitHub Actions 44062503254](https://github.com/gulinodesign-maker/EMT/actions/runs/44062503254); avvio 2026-11-17T10:11:31Z UTC; aggiornamento finale 2026-11-17T10:12:33Z UTC; registrazione 2026-11-17T10:12:45+00:00 UTC; evento pull_request.
- **Commit:** [a7239233ea06](https://github.com/gulinodesign-maker/EMT/commit/a7239233ea06ea304e2c615cea88c9f07e9b677e); versione **1.0**; build **109**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** STATO_PROGETTO.md.

<!-- EMT_RUN:44057096399:ATTEMPT:1 -->
### 2026-11-17T09:36:22Z — CI #371 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 44057096399](https://github.com/gulinodesign-maker/EMT/actions/runs/44057096399); avvio 2026-11-17T09:36:22Z UTC; aggiornamento finale 2026-11-17T09:38:38Z UTC; registrazione 2026-11-17T09:38:47+00:00 UTC; evento push.
- **Commit:** [ee04e30af3d4](https://github.com/gulinodesign-maker/EMT/commit/ee04e30af3d4eb84fe1f4176545e7b9d3f1ce493); versione **1.0**; build **108**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/EcojumboApp.swift, Ecojumbo/Info.plist, Ecojumbo/Models/GPSRideManager.swift, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/CockpitTabs.swift, Ecojumbo/Views/OtherViews.swift, STATO_PROGETTO.md, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build108_directional_motion_bms.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:44056748994:ATTEMPT:1 -->
### 2026-11-17T09:34:08Z — CI #370 · build-108-directional-fades-inertial-bms-power · tentativo 1

- **Esecuzione:** [GitHub Actions 44056748994](https://github.com/gulinodesign-maker/EMT/actions/runs/44056748994); avvio 2026-11-17T09:34:08Z UTC; aggiornamento finale 2026-11-17T09:35:33Z UTC; registrazione 2026-11-17T09:35:45+00:00 UTC; evento pull_request.
- **Commit:** [3b4e2c4dde4c](https://github.com/gulinodesign-maker/EMT/commit/3b4e2c4dde4c243e444ebe9b340b0ec62075306a); versione **1.0**; build **108**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo/Views/CockpitTabs.swift.

<!-- EMT_RUN:44055657525:ATTEMPT:1 -->
### 2026-11-17T09:26:54Z — CI #364 · build-108-directional-fades-inertial-bms-power · tentativo 1

- **Esecuzione:** [GitHub Actions 44055657525](https://github.com/gulinodesign-maker/EMT/actions/runs/44055657525); avvio 2026-11-17T09:26:54Z UTC; aggiornamento finale 2026-11-17T09:33:14Z UTC; registrazione 2026-11-17T09:33:25+00:00 UTC; evento pull_request.
- **Commit:** [dc1ae1263658](https://github.com/gulinodesign-maker/EMT/commit/dc1ae126365821a2c4be6b0e2853473f74ab933d); versione **1.0**; build **108**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_custom_themes_build64.py.

<!-- EMT_RUN:44056149976:ATTEMPT:1 -->
### 2026-11-17T09:30:13Z — CI #369 · build-108-directional-fades-inertial-bms-power · tentativo 1

- **Esecuzione:** [GitHub Actions 44056149976](https://github.com/gulinodesign-maker/EMT/actions/runs/44056149976); avvio 2026-11-17T09:30:13Z UTC; aggiornamento finale 2026-11-17T09:32:47Z UTC; registrazione 2026-11-17T09:32:57+00:00 UTC; evento pull_request.
- **Commit:** [75dd2ae69582](https://github.com/gulinodesign-maker/EMT/commit/75dd2ae695829c88d539aecf4eddfdbac39e79e9); versione **1.0**; build **108**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **fase riuscita, workflow complessivo failure**; Test protocollo JK Bluetooth (sola lettura): **fase riuscita, workflow complessivo failure**; Test barre dinamiche: **fase riuscita, workflow complessivo failure**.
- **Compilazione simulatore:** **FAILURE**.
- **Errori rilevati:** Compila app per simulatore iOS (senza firma Apple). Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build101_daynight_theme_cleanup.py.

<!-- EMT_RUN:44055985399:ATTEMPT:1 -->
### 2026-11-17T09:29:05Z — CI #367 · build-108-directional-fades-inertial-bms-power · tentativo 1

- **Esecuzione:** [GitHub Actions 44055985399](https://github.com/gulinodesign-maker/EMT/actions/runs/44055985399); avvio 2026-11-17T09:29:05Z UTC; aggiornamento finale 2026-11-17T09:29:47Z UTC; registrazione 2026-11-17T09:30:07+00:00 UTC; evento pull_request.
- **Commit:** [4f6b8d050c97](https://github.com/gulinodesign-maker/EMT/commit/4f6b8d050c97e2aa212d14776e15fc46dfe1c310); versione **1.0**; build **108**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_cockpit.py.

<!-- EMT_RUN:44056006421:ATTEMPT:1 -->
### 2026-11-17T09:29:14Z — CI #368 · build-108-directional-fades-inertial-bms-power · tentativo 1

- **Esecuzione:** [GitHub Actions 44056006421](https://github.com/gulinodesign-maker/EMT/actions/runs/44056006421); avvio 2026-11-17T09:29:14Z UTC; aggiornamento finale 2026-11-17T09:29:46Z UTC; registrazione 2026-11-17T09:29:56+00:00 UTC; evento pull_request.
- **Commit:** [402e793af0b8](https://github.com/gulinodesign-maker/EMT/commit/402e793af0b8c4193bdcbbe6f4c2bfb3bd2123bf); versione **1.0**; build **108**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_custom_themes_build64.py.

<!-- EMT_RUN:44055765644:ATTEMPT:1 -->
### 2026-11-17T09:27:37Z — CI #365 · build-108-directional-fades-inertial-bms-power · tentativo 1

- **Esecuzione:** [GitHub Actions 44055765644](https://github.com/gulinodesign-maker/EMT/actions/runs/44055765644); avvio 2026-11-17T09:27:37Z UTC; aggiornamento finale 2026-11-17T09:28:12Z UTC; registrazione 2026-11-17T09:28:37+00:00 UTC; evento pull_request.
- **Commit:** [fc840e694ab9](https://github.com/gulinodesign-maker/EMT/commit/fc840e694ab9a3562fbdf9ddb5515fefdec7669e); versione **1.0**; build **108**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_odo_reset_51.py.

<!-- EMT_RUN:44055791231:ATTEMPT:1 -->
### 2026-11-17T09:27:47Z — CI #366 · build-108-directional-fades-inertial-bms-power · tentativo 1

- **Esecuzione:** [GitHub Actions 44055791231](https://github.com/gulinodesign-maker/EMT/actions/runs/44055791231); avvio 2026-11-17T09:27:47Z UTC; aggiornamento finale 2026-11-17T09:28:11Z UTC; registrazione 2026-11-17T09:28:22+00:00 UTC; evento pull_request.
- **Commit:** [7b2d30d3597b](https://github.com/gulinodesign-maker/EMT/commit/7b2d30d3597ba820ff6374df068da7ededb917b1); versione **1.0**; build **108**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_speed_font_build53.py.

<!-- EMT_RUN:44055627776:ATTEMPT:1 -->
### 2026-11-17T09:26:41Z — CI #360 · build-108-directional-fades-inertial-bms-power · tentativo 1

- **Esecuzione:** [GitHub Actions 44055627776](https://github.com/gulinodesign-maker/EMT/actions/runs/44055627776); avvio 2026-11-17T09:26:41Z UTC; aggiornamento finale 2026-11-17T09:27:45Z UTC; registrazione 2026-11-17T09:28:01+00:00 UTC; evento pull_request.
- **Commit:** [6096c358ccd9](https://github.com/gulinodesign-maker/EMT/commit/6096c358ccd94bf9bd360b358ba0103736942f82); versione **1.0**; build **108**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build61_setup_grid.py.

<!-- EMT_RUN:44055653162:ATTEMPT:1 -->
### 2026-11-17T09:26:52Z — CI #363 · build-108-directional-fades-inertial-bms-power · tentativo 1

- **Esecuzione:** [GitHub Actions 44055653162](https://github.com/gulinodesign-maker/EMT/actions/runs/44055653162); avvio 2026-11-17T09:26:52Z UTC; aggiornamento finale 2026-11-17T09:27:40Z UTC; registrazione 2026-11-17T09:27:51+00:00 UTC; evento pull_request.
- **Commit:** [18ccaa272820](https://github.com/gulinodesign-maker/EMT/commit/18ccaa272820b1036bea1b12bbf0fec633bd9e42); versione **1.0**; build **108**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_cockpit.py.

<!-- EMT_RUN:44055615109:ATTEMPT:1 -->
### 2026-11-17T09:26:36Z — CI #359 · build-108-directional-fades-inertial-bms-power · tentativo 1

- **Esecuzione:** [GitHub Actions 44055615109](https://github.com/gulinodesign-maker/EMT/actions/runs/44055615109); avvio 2026-11-17T09:26:36Z UTC; aggiornamento finale 2026-11-17T09:27:03Z UTC; registrazione 2026-11-17T09:27:21+00:00 UTC; evento pull_request.
- **Commit:** [37813a45d970](https://github.com/gulinodesign-maker/EMT/commit/37813a45d970e323ec5d190619a7f8969a51c1df); versione **1.0**; build **108**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build103_real_tangent_smooth_card_neon.py.

<!-- EMT_RUN:44055426343:ATTEMPT:1 -->
### 2026-11-17T09:25:22Z — CI #358 · build-108-directional-fades-inertial-bms-power · tentativo 1

- **Esecuzione:** [GitHub Actions 44055426343](https://github.com/gulinodesign-maker/EMT/actions/runs/44055426343); avvio 2026-11-17T09:25:22Z UTC; aggiornamento finale 2026-11-17T09:25:51Z UTC; registrazione 2026-11-17T09:26:01+00:00 UTC; evento pull_request.
- **Commit:** [f9e25cbfdf9e](https://github.com/gulinodesign-maker/EMT/commit/f9e25cbfdf9e6c3b7af64d9ee46ec5b837430c9a); versione **1.0**; build **108**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** STATO_PROGETTO.md.

<!-- EMT_RUN:44050674322:ATTEMPT:1 -->
### 2026-11-17T08:54:00Z — CI #357 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 44050674322](https://github.com/gulinodesign-maker/EMT/actions/runs/44050674322); avvio 2026-11-17T08:54:00Z UTC; aggiornamento finale 2026-11-17T08:56:34Z UTC; registrazione 2026-11-17T08:56:43+00:00 UTC; evento push.
- **Commit:** [b5cdb9f440f8](https://github.com/gulinodesign-maker/EMT/commit/b5cdb9f440f8533343d6b2a85158bb7a22eebce4); versione **1.0**; build **107**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CellsView.swift, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/CockpitTabs.swift, Ecojumbo/Views/EcoMusicCockpitPanel.swift, Ecojumbo/Views/EcojumboRootView.swift, Ecojumbo/Views/OtherViews.swift, STATO_PROGETTO.md, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build107_gradient_opacity_icon_ui.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:44050215726:ATTEMPT:1 -->
### 2026-11-17T08:50:45Z — CI #356 · build-107-gradient-opacity-icon-ui · tentativo 1

- **Esecuzione:** [GitHub Actions 44050215726](https://github.com/gulinodesign-maker/EMT/actions/runs/44050215726); avvio 2026-11-17T08:50:45Z UTC; aggiornamento finale 2026-11-17T08:53:38Z UTC; registrazione 2026-11-17T08:53:50+00:00 UTC; evento pull_request.
- **Commit:** [a3b6fe87a649](https://github.com/gulinodesign-maker/EMT/commit/a3b6fe87a649750afc50af2b267d3081d8c56077); versione **1.0**; build **107**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_cockpit.py.

<!-- EMT_RUN:44050061399:ATTEMPT:1 -->
### 2026-11-17T08:49:42Z — CI #355 · build-107-gradient-opacity-icon-ui · tentativo 1

- **Esecuzione:** [GitHub Actions 44050061399](https://github.com/gulinodesign-maker/EMT/actions/runs/44050061399); avvio 2026-11-17T08:49:42Z UTC; aggiornamento finale 2026-11-17T08:50:23Z UTC; registrazione 2026-11-17T08:50:39+00:00 UTC; evento pull_request.
- **Commit:** [026d29822d35](https://github.com/gulinodesign-maker/EMT/commit/026d29822d359e25555a30c7df2c3cc4861e518a); versione **1.0**; build **107**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_custom_themes_build63.py.

<!-- EMT_RUN:44050051692:ATTEMPT:1 -->
### 2026-11-17T08:49:38Z — CI #354 · build-107-gradient-opacity-icon-ui · tentativo 1

- **Esecuzione:** [GitHub Actions 44050051692](https://github.com/gulinodesign-maker/EMT/actions/runs/44050051692); avvio 2026-11-17T08:49:38Z UTC; aggiornamento finale 2026-11-17T08:50:08Z UTC; registrazione 2026-11-17T08:50:23+00:00 UTC; evento pull_request.
- **Commit:** [e9f8ccdfd5d0](https://github.com/gulinodesign-maker/EMT/commit/e9f8ccdfd5d0b7e42b7555b04ce7f7f9d916075f); versione **1.0**; build **107**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_custom_themes_build64.py.

<!-- EMT_RUN:44050024216:ATTEMPT:1 -->
### 2026-11-17T08:49:26Z — CI #352 · build-107-gradient-opacity-icon-ui · tentativo 1

- **Esecuzione:** [GitHub Actions 44050024216](https://github.com/gulinodesign-maker/EMT/actions/runs/44050024216); avvio 2026-11-17T08:49:26Z UTC; aggiornamento finale 2026-11-17T08:49:58Z UTC; registrazione 2026-11-17T08:50:12+00:00 UTC; evento pull_request.
- **Commit:** [d5d718b9f73c](https://github.com/gulinodesign-maker/EMT/commit/d5d718b9f73cca31200a66da42da8215d9bafa80); versione **1.0**; build **107**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build65_ui.py.

<!-- EMT_RUN:44049804644:ATTEMPT:1 -->
### 2026-11-17T08:47:55Z — CI #351 · build-107-gradient-opacity-icon-ui · tentativo 1

- **Esecuzione:** [GitHub Actions 44049804644](https://github.com/gulinodesign-maker/EMT/actions/runs/44049804644); avvio 2026-11-17T08:47:55Z UTC; aggiornamento finale 2026-11-17T08:48:45Z UTC; registrazione 2026-11-17T08:48:55+00:00 UTC; evento pull_request.
- **Commit:** [88955d644d29](https://github.com/gulinodesign-maker/EMT/commit/88955d644d29dddce60485cf4601ee89ab05dcfa); versione **1.0**; build **107**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** STATO_PROGETTO.md.

<!-- EMT_RUN:44045651632:ATTEMPT:1 -->
### 2026-11-17T08:18:46Z — CI #350 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 44045651632](https://github.com/gulinodesign-maker/EMT/actions/runs/44045651632); avvio 2026-11-17T08:18:46Z UTC; aggiornamento finale 2026-11-17T08:21:31Z UTC; registrazione 2026-11-17T08:21:42+00:00 UTC; evento push.
- **Commit:** [0006aa200c11](https://github.com/gulinodesign-maker/EMT/commit/0006aa200c11ee4c2c7ccd7c2b31d03ab44cb754); versione **1.0**; build **106**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/CockpitTabs.swift, STATO_PROGETTO.md, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build106_four_gradient_tiles.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:44044902800:ATTEMPT:1 -->
### 2026-11-17T08:13:30Z — CI #349 · build-106-independent-gradient-controls · tentativo 1

- **Esecuzione:** [GitHub Actions 44044902800](https://github.com/gulinodesign-maker/EMT/actions/runs/44044902800); avvio 2026-11-17T08:13:30Z UTC; aggiornamento finale 2026-11-17T08:18:24Z UTC; registrazione 2026-11-17T08:18:34+00:00 UTC; evento pull_request.
- **Commit:** [971552457645](https://github.com/gulinodesign-maker/EMT/commit/97155245764585a929086b7fbd6cf966e2849abf); versione **1.0**; build **106**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_build104_light_shadow_square_kw.py.

<!-- EMT_RUN:44044775532:ATTEMPT:1 -->
### 2026-11-17T08:12:34Z — CI #348 · build-106-independent-gradient-controls · tentativo 1

- **Esecuzione:** [GitHub Actions 44044775532](https://github.com/gulinodesign-maker/EMT/actions/runs/44044775532); avvio 2026-11-17T08:12:34Z UTC; aggiornamento finale 2026-11-17T08:13:02Z UTC; registrazione 2026-11-17T08:13:26+00:00 UTC; evento pull_request.
- **Commit:** [0673a41bd9c3](https://github.com/gulinodesign-maker/EMT/commit/0673a41bd9c366f1a4d671c440b0bce1fb380ce9); versione **1.0**; build **106**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build91_top_bottom_fades.py.

<!-- EMT_RUN:44044766891:ATTEMPT:1 -->
### 2026-11-17T08:12:31Z — CI #347 · build-106-independent-gradient-controls · tentativo 1

- **Esecuzione:** [GitHub Actions 44044766891](https://github.com/gulinodesign-maker/EMT/actions/runs/44044766891); avvio 2026-11-17T08:12:31Z UTC; aggiornamento finale 2026-11-17T08:12:57Z UTC; registrazione 2026-11-17T08:13:15+00:00 UTC; evento pull_request.
- **Commit:** [b839a14409e9](https://github.com/gulinodesign-maker/EMT/commit/b839a14409e980f9e4e52185ebf528756ebb1895); versione **1.0**; build **106**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build104_light_shadow_square_kw.py.

<!-- EMT_RUN:44044577834:ATTEMPT:1 -->
### 2026-11-17T08:11:10Z — CI #346 · build-106-independent-gradient-controls · tentativo 1

- **Esecuzione:** [GitHub Actions 44044577834](https://github.com/gulinodesign-maker/EMT/actions/runs/44044577834); avvio 2026-11-17T08:11:10Z UTC; aggiornamento finale 2026-11-17T08:12:06Z UTC; registrazione 2026-11-17T08:12:14+00:00 UTC; evento pull_request.
- **Commit:** [9d505a6c90fa](https://github.com/gulinodesign-maker/EMT/commit/9d505a6c90fa10aae9e21f135814b34690743c0c); versione **1.0**; build **106**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** STATO_PROGETTO.md.

<!-- EMT_RUN:44039163179:ATTEMPT:1 -->
### 2026-11-17T07:30:01Z — CI #345 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 44039163179](https://github.com/gulinodesign-maker/EMT/actions/runs/44039163179); avvio 2026-11-17T07:30:01Z UTC; aggiornamento finale 2026-11-17T07:33:26Z UTC; registrazione 2026-11-17T07:33:35+00:00 UTC; evento push.
- **Commit:** [29fd1dfd4213](https://github.com/gulinodesign-maker/EMT/commit/29fd1dfd42136fe7900249d367d81a8b55e2c99e); versione **1.0**; build **105**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Models/EcoMusicManager.swift, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/CockpitTabs.swift, Ecojumbo/Views/EcoMusicCockpitPanel.swift, STATO_PROGETTO.md, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build105_gradient_music.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:44038777605:ATTEMPT:1 -->
### 2026-11-17T07:26:54Z — CI #344 · build-105-gradient-opacity-music-gauge · tentativo 1

- **Esecuzione:** [GitHub Actions 44038777605](https://github.com/gulinodesign-maker/EMT/actions/runs/44038777605); avvio 2026-11-17T07:26:54Z UTC; aggiornamento finale 2026-11-17T07:29:31Z UTC; registrazione 2026-11-17T07:29:40+00:00 UTC; evento pull_request.
- **Commit:** [5aa26d154781](https://github.com/gulinodesign-maker/EMT/commit/5aa26d1547815baa8f4049b9639b6e1f9cccb413); versione **1.0**; build **105**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_build105_gradient_music.py.

<!-- EMT_RUN:44038761928:ATTEMPT:1 -->
### 2026-11-17T07:26:46Z — CI #343 · build-105-gradient-opacity-music-gauge · tentativo 1

- **Esecuzione:** [GitHub Actions 44038761928](https://github.com/gulinodesign-maker/EMT/actions/runs/44038761928); avvio 2026-11-17T07:26:46Z UTC; aggiornamento finale 2026-11-17T07:27:16Z UTC; registrazione 2026-11-17T07:27:27+00:00 UTC; evento pull_request.
- **Commit:** [ee7be4f09a37](https://github.com/gulinodesign-maker/EMT/commit/ee7be4f09a37502c73a10b6e79b94a083fdfdf1c); versione **1.0**; build **105**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Ecojumbo/Models/EcoMusicManager.swift.

<!-- EMT_RUN:44038393549:ATTEMPT:1 -->
### 2026-11-17T07:23:57Z — CI #342 · build-105-gradient-opacity-music-gauge · tentativo 1

- **Esecuzione:** [GitHub Actions 44038393549](https://github.com/gulinodesign-maker/EMT/actions/runs/44038393549); avvio 2026-11-17T07:23:57Z UTC; aggiornamento finale 2026-11-17T07:26:14Z UTC; registrazione 2026-11-17T07:26:24+00:00 UTC; evento pull_request.
- **Commit:** [7c0d9538d969](https://github.com/gulinodesign-maker/EMT/commit/7c0d9538d9691d6d04948419549428ca5c9c1ab2); versione **1.0**; build **105**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **fase riuscita, workflow complessivo failure**; Test protocollo JK Bluetooth (sola lettura): **fase riuscita, workflow complessivo failure**; Test barre dinamiche: **fase riuscita, workflow complessivo failure**.
- **Compilazione simulatore:** **FAILURE**.
- **Errori rilevati:** Compila app per simulatore iOS (senza firma Apple). Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build103_real_tangent_smooth_card_neon.py.

<!-- EMT_RUN:44038160517:ATTEMPT:1 -->
### 2026-11-17T07:22:11Z — CI #341 · build-105-gradient-opacity-music-gauge · tentativo 1

- **Esecuzione:** [GitHub Actions 44038160517](https://github.com/gulinodesign-maker/EMT/actions/runs/44038160517); avvio 2026-11-17T07:22:11Z UTC; aggiornamento finale 2026-11-17T07:22:43Z UTC; registrazione 2026-11-17T07:22:51+00:00 UTC; evento pull_request.
- **Commit:** [438358af47df](https://github.com/gulinodesign-maker/EMT/commit/438358af47dfcf9744cc9f736ca3106145b9baaf); versione **1.0**; build **105**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** STATO_PROGETTO.md.

<!-- EMT_RUN:43973318040:ATTEMPT:1 -->
### 2026-11-16T22:47:02Z — CI #340 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43973318040](https://github.com/gulinodesign-maker/EMT/actions/runs/43973318040); avvio 2026-11-16T22:47:02Z UTC; aggiornamento finale 2026-11-16T22:52:53Z UTC; registrazione 2026-11-16T22:53:02+00:00 UTC; evento push.
- **Commit:** [607d567fac33](https://github.com/gulinodesign-maker/EMT/commit/607d567fac33ba650f91a420272087f66321176c); versione **1.0**; build **104**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/CockpitTabs.swift, STATO_PROGETTO.md, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build104_light_shadow_square_kw.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43972260054:ATTEMPT:1 -->
### 2026-11-16T22:40:11Z — CI #339 · build-104-global-gradient-and-square-power · tentativo 1

- **Esecuzione:** [GitHub Actions 43972260054](https://github.com/gulinodesign-maker/EMT/actions/runs/43972260054); avvio 2026-11-16T22:40:11Z UTC; aggiornamento finale 2026-11-16T22:46:39Z UTC; registrazione 2026-11-16T22:46:49+00:00 UTC; evento pull_request.
- **Commit:** [89da237fae9f](https://github.com/gulinodesign-maker/EMT/commit/89da237fae9f73d7d8bb578fbf79435e42d98d26); versione **1.0**; build **104**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_custom_themes_build63.py.

<!-- EMT_RUN:43972087391:ATTEMPT:1 -->
### 2026-11-16T22:39:04Z — CI #338 · build-104-global-gradient-and-square-power · tentativo 1

- **Esecuzione:** [GitHub Actions 43972087391](https://github.com/gulinodesign-maker/EMT/actions/runs/43972087391); avvio 2026-11-16T22:39:04Z UTC; aggiornamento finale 2026-11-16T22:39:39Z UTC; registrazione 2026-11-16T22:39:49+00:00 UTC; evento pull_request.
- **Commit:** [3ab71f314ba4](https://github.com/gulinodesign-maker/EMT/commit/3ab71f314ba4945c14aa0b9952668b274062f558); versione **1.0**; build **104**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43962979637:ATTEMPT:1 -->
### 2026-11-16T21:43:38Z — CI #337 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43962979637](https://github.com/gulinodesign-maker/EMT/actions/runs/43962979637); avvio 2026-11-16T21:43:38Z UTC; aggiornamento finale 2026-11-16T21:46:07Z UTC; registrazione 2026-11-16T21:46:17+00:00 UTC; evento push.
- **Commit:** [43ccf84bdc79](https://github.com/gulinodesign-maker/EMT/commit/43ccf84bdc79b52650ae5f5e36b851eca39fb703); versione **1.0**; build **103**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/EcojumboRootView.swift, STATO_PROGETTO.md, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build103_real_tangent_smooth_card_neon.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43961984722:ATTEMPT:1 -->
### 2026-11-16T21:37:35Z — CI #336 · build-103-telemetry-visual-layout · tentativo 1

- **Esecuzione:** [GitHub Actions 43961984722](https://github.com/gulinodesign-maker/EMT/actions/runs/43961984722); avvio 2026-11-16T21:37:35Z UTC; aggiornamento finale 2026-11-16T21:43:06Z UTC; registrazione 2026-11-16T21:43:23+00:00 UTC; evento pull_request.
- **Commit:** [0fc77637500d](https://github.com/gulinodesign-maker/EMT/commit/0fc77637500d53e7e6a471fd795c00a51378aa21); versione **1.0**; build **103**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_build94_preview_dial_geometry.py.

<!-- EMT_RUN:43961729864:ATTEMPT:1 -->
### 2026-11-16T21:36:06Z — CI #335 · build-103-telemetry-visual-layout · tentativo 1

- **Esecuzione:** [GitHub Actions 43961729864](https://github.com/gulinodesign-maker/EMT/actions/runs/43961729864); avvio 2026-11-16T21:36:06Z UTC; aggiornamento finale 2026-11-16T21:36:50Z UTC; registrazione 2026-11-16T21:37:02+00:00 UTC; evento pull_request.
- **Commit:** [662339c33204](https://github.com/gulinodesign-maker/EMT/commit/662339c3320486a266e4b6db4dc4b5a950384a21); versione **1.0**; build **103**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build74_speed_phases_neon.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_telemetry_dock_build62.py.

<!-- EMT_RUN:43961402211:ATTEMPT:1 -->
### 2026-11-16T21:34:11Z — CI #334 · build-103-telemetry-visual-layout · tentativo 1

- **Esecuzione:** [GitHub Actions 43961402211](https://github.com/gulinodesign-maker/EMT/actions/runs/43961402211); avvio 2026-11-16T21:34:11Z UTC; aggiornamento finale 2026-11-16T21:35:04Z UTC; registrazione 2026-11-16T21:35:16+00:00 UTC; evento pull_request.
- **Commit:** [e458435cf43a](https://github.com/gulinodesign-maker/EMT/commit/e458435cf43ae2051f4a79e46347d621d59cdafe); versione **1.0**; build **103**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_version.py.

<!-- EMT_RUN:43957511802:ATTEMPT:1 -->
### 2026-11-16T21:11:28Z — CI #333 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43957511802](https://github.com/gulinodesign-maker/EMT/actions/runs/43957511802); avvio 2026-11-16T21:11:28Z UTC; aggiornamento finale 2026-11-16T21:14:27Z UTC; registrazione 2026-11-16T21:14:38+00:00 UTC; evento push.
- **Commit:** [bc101400a72d](https://github.com/gulinodesign-maker/EMT/commit/bc101400a72d426bcd7d29bbdf8807c492799781); versione **1.0**; build **102**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/EcojumboRootView.swift, STATO_PROGETTO.md, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build102_dock_power_weather_reset.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43956946799:ATTEMPT:1 -->
### 2026-11-16T21:08:10Z — CI #332 · build-102-dock-ten-power-weather-reset · tentativo 1

- **Esecuzione:** [GitHub Actions 43956946799](https://github.com/gulinodesign-maker/EMT/actions/runs/43956946799); avvio 2026-11-16T21:08:10Z UTC; aggiornamento finale 2026-11-16T21:10:57Z UTC; registrazione 2026-11-16T21:11:09+00:00 UTC; evento pull_request.
- **Commit:** [4ab9864735aa](https://github.com/gulinodesign-maker/EMT/commit/4ab9864735aadc755726d45d92a45257b3a7bb3c); versione **1.0**; build **102**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_build68_gradient_layout.py, Tests/verify_build70_no_gradients_centered.py.

<!-- EMT_RUN:43956678110:ATTEMPT:1 -->
### 2026-11-16T21:06:37Z — CI #331 · build-102-dock-ten-power-weather-reset · tentativo 1

- **Esecuzione:** [GitHub Actions 43956678110](https://github.com/gulinodesign-maker/EMT/actions/runs/43956678110); avvio 2026-11-16T21:06:37Z UTC; aggiornamento finale 2026-11-16T21:07:10Z UTC; registrazione 2026-11-16T21:07:23+00:00 UTC; evento pull_request.
- **Commit:** [1a67a99d4ff8](https://github.com/gulinodesign-maker/EMT/commit/1a67a99d4ff8f98b0d5cab7e76459662f90c3386); versione **1.0**; build **102**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43951128796:ATTEMPT:1 -->
### 2026-11-16T20:34:09Z — CI #330 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43951128796](https://github.com/gulinodesign-maker/EMT/actions/runs/43951128796); avvio 2026-11-16T20:34:09Z UTC; aggiornamento finale 2026-11-16T20:36:36Z UTC; registrazione 2026-11-16T20:36:46+00:00 UTC; evento push.
- **Commit:** [832a0bb90d98](https://github.com/gulinodesign-maker/EMT/commit/832a0bb90d98808a474b7725d274d9bf27aeb668); versione **1.0**; build **101**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** .github/workflows/ios-build.yml, Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/CockpitTabs.swift, STATO_PROGETTO.md, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build101_daynight_theme_cleanup.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43950585975:ATTEMPT:1 -->
### 2026-11-16T20:31:04Z — CI #329 · build-101-day-topbar-theme-cleanup · tentativo 1

- **Esecuzione:** [GitHub Actions 43950585975](https://github.com/gulinodesign-maker/EMT/actions/runs/43950585975); avvio 2026-11-16T20:31:04Z UTC; aggiornamento finale 2026-11-16T20:33:24Z UTC; registrazione 2026-11-16T20:33:37+00:00 UTC; evento pull_request.
- **Commit:** [d943e119c252](https://github.com/gulinodesign-maker/EMT/commit/d943e119c252c7b2a9bb818794afb16749d83225); versione **1.0**; build **101**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo/Views/CockpitComponents.swift.

<!-- EMT_RUN:43950137760:ATTEMPT:1 -->
### 2026-11-16T20:28:27Z — CI #328 · build-101-day-topbar-theme-cleanup · tentativo 1

- **Esecuzione:** [GitHub Actions 43950137760](https://github.com/gulinodesign-maker/EMT/actions/runs/43950137760); avvio 2026-11-16T20:28:27Z UTC; aggiornamento finale 2026-11-16T20:30:23Z UTC; registrazione 2026-11-16T20:30:33+00:00 UTC; evento pull_request.
- **Commit:** [89146b6e0660](https://github.com/gulinodesign-maker/EMT/commit/89146b6e066070d2d78e0c1a72b79e6ddfc3a0a6); versione **1.0**; build **101**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **fase riuscita, workflow complessivo failure**; Test protocollo JK Bluetooth (sola lettura): **fase riuscita, workflow complessivo failure**; Test barre dinamiche: **fase riuscita, workflow complessivo failure**.
- **Compilazione simulatore:** **FAILURE**.
- **Errori rilevati:** Compila app per simulatore iOS (senza firma Apple). Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build95_map_concentric.py, Tests/verify_custom_themes_build64.py.

<!-- EMT_RUN:43949985711:ATTEMPT:1 -->
### 2026-11-16T20:27:34Z — CI #327 · build-101-day-topbar-theme-cleanup · tentativo 1

- **Esecuzione:** [GitHub Actions 43949985711](https://github.com/gulinodesign-maker/EMT/actions/runs/43949985711); avvio 2026-11-16T20:27:34Z UTC; aggiornamento finale 2026-11-16T20:28:09Z UTC; registrazione 2026-11-16T20:28:19+00:00 UTC; evento pull_request.
- **Commit:** [b2cf69f79999](https://github.com/gulinodesign-maker/EMT/commit/b2cf69f799996dce39d4230aa55a4a0400f52140); versione **1.0**; build **101**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build93_geometry_preview.py.

<!-- EMT_RUN:43949855018:ATTEMPT:1 -->
### 2026-11-16T20:26:48Z — CI #326 · build-101-day-topbar-theme-cleanup · tentativo 1

- **Esecuzione:** [GitHub Actions 43949855018](https://github.com/gulinodesign-maker/EMT/actions/runs/43949855018); avvio 2026-11-16T20:26:48Z UTC; aggiornamento finale 2026-11-16T20:27:18Z UTC; registrazione 2026-11-16T20:27:29+00:00 UTC; evento pull_request.
- **Commit:** [31b15fb21db4](https://github.com/gulinodesign-maker/EMT/commit/31b15fb21db4759789a9e8b528c9b02a444c2aef); versione **1.0**; build **101**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** .github/workflows/ios-build.yml.

<!-- EMT_RUN:43949714946:ATTEMPT:1 -->
### 2026-11-16T20:26:00Z — CI #325 · build-101-day-topbar-theme-cleanup · tentativo 1

- **Esecuzione:** [GitHub Actions 43949714946](https://github.com/gulinodesign-maker/EMT/actions/runs/43949714946); avvio 2026-11-16T20:26:00Z UTC; aggiornamento finale 2026-11-16T20:26:28Z UTC; registrazione 2026-11-16T20:26:37+00:00 UTC; evento pull_request.
- **Commit:** [0c1d4ca4063c](https://github.com/gulinodesign-maker/EMT/commit/0c1d4ca4063c3156304b7350b5f6155f05946607); versione **1.0**; build **101**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build92_twenty_shades.py.

<!-- EMT_RUN:43949526998:ATTEMPT:1 -->
### 2026-11-16T20:24:55Z — CI #324 · build-101-day-topbar-theme-cleanup · tentativo 1

- **Esecuzione:** [GitHub Actions 43949526998](https://github.com/gulinodesign-maker/EMT/actions/runs/43949526998); avvio 2026-11-16T20:24:55Z UTC; aggiornamento finale 2026-11-16T20:25:27Z UTC; registrazione 2026-11-16T20:25:43+00:00 UTC; evento pull_request.
- **Commit:** [e6fc240ff224](https://github.com/gulinodesign-maker/EMT/commit/e6fc240ff224acabe3f06cfcadf6b6de6386cbf2); versione **1.0**; build **101**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build91_top_bottom_fades.py.

<!-- EMT_RUN:43949288047:ATTEMPT:1 -->
### 2026-11-16T20:23:32Z — CI #323 · build-101-day-topbar-theme-cleanup · tentativo 1

- **Esecuzione:** [GitHub Actions 43949288047](https://github.com/gulinodesign-maker/EMT/actions/runs/43949288047); avvio 2026-11-16T20:23:32Z UTC; aggiornamento finale 2026-11-16T20:24:02Z UTC; registrazione 2026-11-16T20:24:13+00:00 UTC; evento pull_request.
- **Commit:** [4dab4fb985f9](https://github.com/gulinodesign-maker/EMT/commit/4dab4fb985f9e3d3c695826f89b19da46b60cb93); versione **1.0**; build **101**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build95_map_concentric.py.

<!-- EMT_RUN:43949004431:ATTEMPT:1 -->
### 2026-11-16T20:21:54Z — CI #322 · build-101-day-topbar-theme-cleanup · tentativo 1

- **Esecuzione:** [GitHub Actions 43949004431](https://github.com/gulinodesign-maker/EMT/actions/runs/43949004431); avvio 2026-11-16T20:21:54Z UTC; aggiornamento finale 2026-11-16T20:22:28Z UTC; registrazione 2026-11-16T20:22:38+00:00 UTC; evento pull_request.
- **Commit:** [49d6409a8d4b](https://github.com/gulinodesign-maker/EMT/commit/49d6409a8d4b52a85c8ba7474bd916ccfb421b9f); versione **1.0**; build **101**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build89_layer_edges.py.

<!-- EMT_RUN:43948800477:ATTEMPT:1 -->
### 2026-11-16T20:20:43Z — CI #321 · build-101-day-topbar-theme-cleanup · tentativo 1

- **Esecuzione:** [GitHub Actions 43948800477](https://github.com/gulinodesign-maker/EMT/actions/runs/43948800477); avvio 2026-11-16T20:20:43Z UTC; aggiornamento finale 2026-11-16T20:21:06Z UTC; registrazione 2026-11-16T20:21:17+00:00 UTC; evento pull_request.
- **Commit:** [709bdf47d791](https://github.com/gulinodesign-maker/EMT/commit/709bdf47d791d809f6d0c719b9f878bd9f07eecf); versione **1.0**; build **101**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build74_speed_phases_neon.py.

<!-- EMT_RUN:43948625945:ATTEMPT:1 -->
### 2026-11-16T20:19:44Z — CI #320 · build-101-day-topbar-theme-cleanup · tentativo 1

- **Esecuzione:** [GitHub Actions 43948625945](https://github.com/gulinodesign-maker/EMT/actions/runs/43948625945); avvio 2026-11-16T20:19:44Z UTC; aggiornamento finale 2026-11-16T20:20:09Z UTC; registrazione 2026-11-16T20:20:21+00:00 UTC; evento pull_request.
- **Commit:** [bfd284e216c5](https://github.com/gulinodesign-maker/EMT/commit/bfd284e216c510f75032cc3118e15b145704471c); versione **1.0**; build **101**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build74_speed_phases_neon.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build95_map_concentric.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py.

<!-- EMT_RUN:43948305706:ATTEMPT:1 -->
### 2026-11-16T20:17:51Z — CI #319 · build-101-day-topbar-theme-cleanup · tentativo 1

- **Esecuzione:** [GitHub Actions 43948305706](https://github.com/gulinodesign-maker/EMT/actions/runs/43948305706); avvio 2026-11-16T20:17:51Z UTC; aggiornamento finale 2026-11-16T20:18:18Z UTC; registrazione 2026-11-16T20:18:33+00:00 UTC; evento pull_request.
- **Commit:** [b3a389766511](https://github.com/gulinodesign-maker/EMT/commit/b3a3897665119931f6d07cfae2933eb75d47050f); versione **1.0**; build **101**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build73_settings_glow_speed.py.

<!-- EMT_RUN:43948077040:ATTEMPT:1 -->
### 2026-11-16T20:16:32Z — CI #318 · build-101-day-topbar-theme-cleanup · tentativo 1

- **Esecuzione:** [GitHub Actions 43948077040](https://github.com/gulinodesign-maker/EMT/actions/runs/43948077040); avvio 2026-11-16T20:16:32Z UTC; aggiornamento finale 2026-11-16T20:17:15Z UTC; registrazione 2026-11-16T20:17:24+00:00 UTC; evento pull_request.
- **Commit:** [60b52f2fea30](https://github.com/gulinodesign-maker/EMT/commit/60b52f2fea30a9dcfe311ca2867ce3444c0a2a59); versione **1.0**; build **101**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build65_ui.py.

<!-- EMT_RUN:43947886259:ATTEMPT:1 -->
### 2026-11-16T20:15:28Z — CI #317 · build-101-day-topbar-theme-cleanup · tentativo 1

- **Esecuzione:** [GitHub Actions 43947886259](https://github.com/gulinodesign-maker/EMT/actions/runs/43947886259); avvio 2026-11-16T20:15:28Z UTC; aggiornamento finale 2026-11-16T20:16:00Z UTC; registrazione 2026-11-16T20:16:13+00:00 UTC; evento pull_request.
- **Commit:** [a5636ab62fcc](https://github.com/gulinodesign-maker/EMT/commit/a5636ab62fccdb3db77f0bf9043c9d3c497bbc02); versione **1.0**; build **101**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43936937883:ATTEMPT:1 -->
### 2026-11-16T19:12:42Z — CI #316 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43936937883](https://github.com/gulinodesign-maker/EMT/actions/runs/43936937883); avvio 2026-11-16T19:12:42Z UTC; aggiornamento finale 2026-11-16T19:15:14Z UTC; registrazione 2026-11-16T19:15:29+00:00 UTC; evento push.
- **Commit:** [dd152290ee2a](https://github.com/gulinodesign-maker/EMT/commit/dd152290ee2ace306c07a0e64392e48932c12e01); versione **1.0**; build **100**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/CockpitTabs.swift, STATO_PROGETTO.md, Tests/verify_build100_luminous_rings_power_weather.py, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43936597488:ATTEMPT:1 -->
### 2026-11-16T19:10:45Z — CI #315 · build-100-luminous-double-ring-power-temp · tentativo 1

- **Esecuzione:** [GitHub Actions 43936597488](https://github.com/gulinodesign-maker/EMT/actions/runs/43936597488); avvio 2026-11-16T19:10:45Z UTC; aggiornamento finale 2026-11-16T19:12:16Z UTC; registrazione 2026-11-16T19:12:26+00:00 UTC; evento pull_request.
- **Commit:** [31e134717354](https://github.com/gulinodesign-maker/EMT/commit/31e13471735438b97e7ead80cbd8c783a3991319); versione **1.0**; build **100**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_build91_top_bottom_fades.py.

<!-- EMT_RUN:43936414613:ATTEMPT:1 -->
### 2026-11-16T19:09:45Z — CI #314 · build-100-luminous-double-ring-power-temp · tentativo 1

- **Esecuzione:** [GitHub Actions 43936414613](https://github.com/gulinodesign-maker/EMT/actions/runs/43936414613); avvio 2026-11-16T19:09:45Z UTC; aggiornamento finale 2026-11-16T19:10:19Z UTC; registrazione 2026-11-16T19:10:30+00:00 UTC; evento pull_request.
- **Commit:** [f6e5b13f84bf](https://github.com/gulinodesign-maker/EMT/commit/f6e5b13f84bff694d1d8dd2f9aabef2d33097733); versione **1.0**; build **100**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build68_gradient_layout.py.

<!-- EMT_RUN:43936256052:ATTEMPT:1 -->
### 2026-11-16T19:08:50Z — CI #313 · build-100-luminous-double-ring-power-temp · tentativo 1

- **Esecuzione:** [GitHub Actions 43936256052](https://github.com/gulinodesign-maker/EMT/actions/runs/43936256052); avvio 2026-11-16T19:08:50Z UTC; aggiornamento finale 2026-11-16T19:09:18Z UTC; registrazione 2026-11-16T19:09:31+00:00 UTC; evento pull_request.
- **Commit:** [dbca7e243037](https://github.com/gulinodesign-maker/EMT/commit/dbca7e243037f9a9d10735b194b40d0050623b94); versione **1.0**; build **100**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build66_symmetry_ring.py, Tests/verify_build85_left_topbar_off.py.

<!-- EMT_RUN:43920870463:ATTEMPT:1 -->
### 2026-11-16T17:40:38Z — CI #312 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43920870463](https://github.com/gulinodesign-maker/EMT/actions/runs/43920870463); avvio 2026-11-16T17:40:38Z UTC; aggiornamento finale 2026-11-16T17:43:31Z UTC; registrazione 2026-11-16T17:43:57+00:00 UTC; evento push.
- **Commit:** [b3c4161bbac6](https://github.com/gulinodesign-maker/EMT/commit/b3c4161bbac695df3b0a18856c945e79a2e7d40f); versione **1.0**; build **99**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Models/EcoMusicManager.swift, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/EcoMusicCockpitPanel.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_build99_music_search_clip.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43920161379:ATTEMPT:1 -->
### 2026-11-16T17:36:32Z — CI #311 · build-99-music-library-search-map-clip · tentativo 1

- **Esecuzione:** [GitHub Actions 43920161379](https://github.com/gulinodesign-maker/EMT/actions/runs/43920161379); avvio 2026-11-16T17:36:32Z UTC; aggiornamento finale 2026-11-16T17:40:15Z UTC; registrazione 2026-11-16T17:40:25+00:00 UTC; evento pull_request.
- **Commit:** [5e8fc5b35413](https://github.com/gulinodesign-maker/EMT/commit/5e8fc5b35413caefa5f5e647819faffbe54c065c); versione **1.0**; build **99**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_build98_inapp_music.py.

<!-- EMT_RUN:43919977547:ATTEMPT:1 -->
### 2026-11-16T17:35:30Z — CI #310 · build-99-music-library-search-map-clip · tentativo 1

- **Esecuzione:** [GitHub Actions 43919977547](https://github.com/gulinodesign-maker/EMT/actions/runs/43919977547); avvio 2026-11-16T17:35:30Z UTC; aggiornamento finale 2026-11-16T17:36:03Z UTC; registrazione 2026-11-16T17:36:22+00:00 UTC; evento pull_request.
- **Commit:** [054a3ef32665](https://github.com/gulinodesign-maker/EMT/commit/054a3ef32665290a52c6b8c0893440beb1f9e80f); versione **1.0**; build **99**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build66_symmetry_ring.py, Tests/verify_build98_inapp_music.py.

<!-- EMT_RUN:43919767706:ATTEMPT:1 -->
### 2026-11-16T17:34:21Z — CI #309 · build-99-music-library-search-map-clip · tentativo 1

- **Esecuzione:** [GitHub Actions 43919767706](https://github.com/gulinodesign-maker/EMT/actions/runs/43919767706); avvio 2026-11-16T17:34:21Z UTC; aggiornamento finale 2026-11-16T17:34:53Z UTC; registrazione 2026-11-16T17:35:05+00:00 UTC; evento pull_request.
- **Commit:** [9b0a837a058f](https://github.com/gulinodesign-maker/EMT/commit/9b0a837a058ffb539f72f821402ab81f58397a04); versione **1.0**; build **99**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43914818588:ATTEMPT:1 -->
### 2026-11-16T17:06:30Z — CI #308 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43914818588](https://github.com/gulinodesign-maker/EMT/actions/runs/43914818588); avvio 2026-11-16T17:06:30Z UTC; aggiornamento finale 2026-11-16T17:09:50Z UTC; registrazione 2026-11-16T17:10:12+00:00 UTC; evento push.
- **Commit:** [0bd00b4129ac](https://github.com/gulinodesign-maker/EMT/commit/0bd00b4129ac9ae35adc9ac06e1b919375d9a831); versione **1.0**; build **98**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Info.plist, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/EcoMusicCockpitPanel.swift, Ecojumbo/Views/EcojumboRootView.swift, Ecojumbo/Views/OtherViews.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_build98_inapp_music.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_map_contour_build48.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43914133845:ATTEMPT:1 -->
### 2026-11-16T17:02:47Z — CI #307 · build-98-inapp-musickit-cockpit · tentativo 1

- **Esecuzione:** [GitHub Actions 43914133845](https://github.com/gulinodesign-maker/EMT/actions/runs/43914133845); avvio 2026-11-16T17:02:47Z UTC; aggiornamento finale 2026-11-16T17:05:54Z UTC; registrazione 2026-11-16T17:06:07+00:00 UTC; evento pull_request.
- **Commit:** [c0e7c8b5513d](https://github.com/gulinodesign-maker/EMT/commit/c0e7c8b5513de3c3f98ad5697d83f9ade8ecd1af); versione **1.0**; build **98**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_map_contour_build48.py.

<!-- EMT_RUN:43913956491:ATTEMPT:1 -->
### 2026-11-16T17:01:47Z — CI #306 · build-98-inapp-musickit-cockpit · tentativo 1

- **Esecuzione:** [GitHub Actions 43913956491](https://github.com/gulinodesign-maker/EMT/actions/runs/43913956491); avvio 2026-11-16T17:01:47Z UTC; aggiornamento finale 2026-11-16T17:02:21Z UTC; registrazione 2026-11-16T17:02:32+00:00 UTC; evento pull_request.
- **Commit:** [d59cf36cb4bb](https://github.com/gulinodesign-maker/EMT/commit/d59cf36cb4bb1eb5f8ecf530640b9e49d3ac5d1c); versione **1.0**; build **98**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build85_left_topbar_off.py.

<!-- EMT_RUN:43913864497:ATTEMPT:1 -->
### 2026-11-16T17:01:17Z — CI #305 · build-98-inapp-musickit-cockpit · tentativo 1

- **Esecuzione:** [GitHub Actions 43913864497](https://github.com/gulinodesign-maker/EMT/actions/runs/43913864497); avvio 2026-11-16T17:01:17Z UTC; aggiornamento finale 2026-11-16T17:02:02Z UTC; registrazione 2026-11-16T17:02:13+00:00 UTC; evento pull_request.
- **Commit:** [df9452f8db36](https://github.com/gulinodesign-maker/EMT/commit/df9452f8db36f818e10652e8127105626397dde5); versione **1.0**; build **98**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Ecojumbo/Views/CockpitComponents.swift.

<!-- EMT_RUN:43913712432:ATTEMPT:1 -->
### 2026-11-16T17:00:30Z — CI #304 · build-98-inapp-musickit-cockpit · tentativo 1

- **Esecuzione:** [GitHub Actions 43913712432](https://github.com/gulinodesign-maker/EMT/actions/runs/43913712432); avvio 2026-11-16T17:00:30Z UTC; aggiornamento finale 2026-11-16T17:00:59Z UTC; registrazione 2026-11-16T17:01:10+00:00 UTC; evento pull_request.
- **Commit:** [e63d0f31cc17](https://github.com/gulinodesign-maker/EMT/commit/e63d0f31cc17cf2a51a5e825ae1f19c647715324); versione **1.0**; build **98**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build66_symmetry_ring.py, Tests/verify_cockpit.py, Tests/verify_telemetry_dock_build62.py.

<!-- EMT_RUN:43913515527:ATTEMPT:1 -->
### 2026-11-16T16:59:25Z — CI #303 · build-98-inapp-musickit-cockpit · tentativo 1

- **Esecuzione:** [GitHub Actions 43913515527](https://github.com/gulinodesign-maker/EMT/actions/runs/43913515527); avvio 2026-11-16T16:59:25Z UTC; aggiornamento finale 2026-11-16T17:00:40Z UTC; registrazione 2026-11-16T17:00:51+00:00 UTC; evento pull_request.
- **Commit:** [427427dda777](https://github.com/gulinodesign-maker/EMT/commit/427427dda77764fcf115b47698e2ec6960568970); versione **1.0**; build **98**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build98_inapp_music.py.

<!-- EMT_RUN:43902311603:ATTEMPT:1 -->
### 2026-11-16T15:58:36Z — CI #302 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43902311603](https://github.com/gulinodesign-maker/EMT/actions/runs/43902311603); avvio 2026-11-16T15:58:36Z UTC; aggiornamento finale 2026-11-16T16:02:00Z UTC; registrazione 2026-11-16T16:02:13+00:00 UTC; evento push.
- **Commit:** [6cdd68037820](https://github.com/gulinodesign-maker/EMT/commit/6cdd68037820db4a7747af16aadb1c5355282894); versione **1.0**; build **97**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/EcojumboApp.swift, Ecojumbo/Info.plist, Ecojumbo/Models/EcoMusicManager.swift, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/EcoMusicCockpitPanel.swift, Ecojumbo/Views/EcojumboRootView.swift, Ecojumbo/Views/OtherViews.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_build97_music_cockpit.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43901676522:ATTEMPT:1 -->
### 2026-11-16T15:55:11Z — CI #301 · build-97-cockpit-music · tentativo 1

- **Esecuzione:** [GitHub Actions 43901676522](https://github.com/gulinodesign-maker/EMT/actions/runs/43901676522); avvio 2026-11-16T15:55:11Z UTC; aggiornamento finale 2026-11-16T15:58:04Z UTC; registrazione 2026-11-16T15:58:16+00:00 UTC; evento pull_request.
- **Commit:** [9ce4460c9615](https://github.com/gulinodesign-maker/EMT/commit/9ce4460c9615d4dbbfc91bf69a713406b3394d0f); versione **1.0**; build **97**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo/Models/EcoMusicManager.swift.

<!-- EMT_RUN:43901117533:ATTEMPT:1 -->
### 2026-11-16T15:52:16Z — CI #300 · build-97-cockpit-music · tentativo 1

- **Esecuzione:** [GitHub Actions 43901117533](https://github.com/gulinodesign-maker/EMT/actions/runs/43901117533); avvio 2026-11-16T15:52:16Z UTC; aggiornamento finale 2026-11-16T15:52:47Z UTC; registrazione 2026-11-16T15:53:01+00:00 UTC; evento pull_request.
- **Commit:** [b8bd851a71f8](https://github.com/gulinodesign-maker/EMT/commit/b8bd851a71f80b5fd9545c4b2b5b68702006f19c); versione **1.0**; build **97**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py.

<!-- EMT_RUN:43900452734:ATTEMPT:1 -->
### 2026-11-16T15:48:44Z — CI #299 · build-97-cockpit-music · tentativo 1

- **Esecuzione:** [GitHub Actions 43900452734](https://github.com/gulinodesign-maker/EMT/actions/runs/43900452734); avvio 2026-11-16T15:48:44Z UTC; aggiornamento finale 2026-11-16T15:49:35Z UTC; registrazione 2026-11-16T15:49:45+00:00 UTC; evento pull_request.
- **Commit:** [d17b6ad2f499](https://github.com/gulinodesign-maker/EMT/commit/d17b6ad2f499f40d6a2d476c0613626c3b619528); versione **1.0**; build **97**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Ecojumbo/Views/EcoMusicCockpitPanel.swift.

<!-- EMT_RUN:43900393744:ATTEMPT:1 -->
### 2026-11-16T15:48:25Z — CI #298 · build-97-cockpit-music · tentativo 1

- **Esecuzione:** [GitHub Actions 43900393744](https://github.com/gulinodesign-maker/EMT/actions/runs/43900393744); avvio 2026-11-16T15:48:25Z UTC; aggiornamento finale 2026-11-16T15:48:47Z UTC; registrazione 2026-11-16T15:49:01+00:00 UTC; evento pull_request.
- **Commit:** [1c7e7d8b0e38](https://github.com/gulinodesign-maker/EMT/commit/1c7e7d8b0e38eb2ef4d4ab6d9f7170157861a3b3); versione **1.0**; build **97**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build66_symmetry_ring.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_menu_orientation_build58.py.

<!-- EMT_RUN:43899426821:ATTEMPT:1 -->
### 2026-11-16T15:43:17Z — CI #295 · build-97-cockpit-music · tentativo 1

- **Esecuzione:** [GitHub Actions 43899426821](https://github.com/gulinodesign-maker/EMT/actions/runs/43899426821); avvio 2026-11-16T15:43:17Z UTC; aggiornamento finale 2026-11-16T15:45:20Z UTC; registrazione 2026-11-16T15:45:37+00:00 UTC; evento pull_request.
- **Commit:** [17aa582160e1](https://github.com/gulinodesign-maker/EMT/commit/17aa582160e1860021433722f6dc2c1b234e57d9); versione **1.0**; build **97**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py.

<!-- EMT_RUN:43899717597:ATTEMPT:1 -->
### 2026-11-16T15:44:50Z — CI #297 · build-97-cockpit-music · tentativo 1

- **Esecuzione:** [GitHub Actions 43899717597](https://github.com/gulinodesign-maker/EMT/actions/runs/43899717597); avvio 2026-11-16T15:44:50Z UTC; aggiornamento finale 2026-11-16T15:45:16Z UTC; registrazione 2026-11-16T15:45:27+00:00 UTC; evento pull_request.
- **Commit:** [e8544ef3bf6a](https://github.com/gulinodesign-maker/EMT/commit/e8544ef3bf6a253f274c8f8186f81894c81934ab); versione **1.0**; build **97**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build60_setup_navigation.py, Tests/verify_build65_ui.py, Tests/verify_cockpit.py, Tests/verify_telemetry_dock_build62.py.

<!-- EMT_RUN:43899492576:ATTEMPT:1 -->
### 2026-11-16T15:43:37Z — CI #296 · build-97-cockpit-music · tentativo 1

- **Esecuzione:** [GitHub Actions 43899492576](https://github.com/gulinodesign-maker/EMT/actions/runs/43899492576); avvio 2026-11-16T15:43:37Z UTC; aggiornamento finale 2026-11-16T15:44:03Z UTC; registrazione 2026-11-16T15:44:16+00:00 UTC; evento pull_request.
- **Commit:** [65b2f25965d0](https://github.com/gulinodesign-maker/EMT/commit/65b2f25965d0f0a00ac0034980c3cf7606796526); versione **1.0**; build **97**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py.

<!-- EMT_RUN:43898945313:ATTEMPT:1 -->
### 2026-11-16T15:40:41Z — CI #294 · build-97-cockpit-music · tentativo 1

- **Esecuzione:** [GitHub Actions 43898945313](https://github.com/gulinodesign-maker/EMT/actions/runs/43898945313); avvio 2026-11-16T15:40:41Z UTC; aggiornamento finale 2026-11-16T15:41:15Z UTC; registrazione 2026-11-16T15:41:27+00:00 UTC; evento pull_request.
- **Commit:** [942a1566a778](https://github.com/gulinodesign-maker/EMT/commit/942a1566a7784695fe63ea435b2ecbf13ac94b1c); versione **1.0**; build **97**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** STATO_PROGETTO.md.

<!-- EMT_RUN:43894439872:ATTEMPT:1 -->
### 2026-11-16T15:15:47Z — CI #293 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43894439872](https://github.com/gulinodesign-maker/EMT/actions/runs/43894439872); avvio 2026-11-16T15:15:47Z UTC; aggiornamento finale 2026-11-16T15:17:26Z UTC; registrazione 2026-11-16T15:17:40+00:00 UTC; evento push.
- **Commit:** [6b7d8c7026f3](https://github.com/gulinodesign-maker/EMT/commit/6b7d8c7026f3a6d071437b10a4bd12009ca1a8f9); versione **1.0**; build **96**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_build96_topbar_flush.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43893977759:ATTEMPT:1 -->
### 2026-11-16T15:13:07Z — CI #292 · build-96-topbar-gradient-flush-metal · tentativo 1

- **Esecuzione:** [GitHub Actions 43893977759](https://github.com/gulinodesign-maker/EMT/actions/runs/43893977759); avvio 2026-11-16T15:13:07Z UTC; aggiornamento finale 2026-11-16T15:14:57Z UTC; registrazione 2026-11-16T15:15:07+00:00 UTC; evento pull_request.
- **Commit:** [882240d575ce](https://github.com/gulinodesign-maker/EMT/commit/882240d575ce744b2b5e5a1d60efc8d80740cd14); versione **1.0**; build **96**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43887263116:ATTEMPT:1 -->
### 2026-11-16T14:35:11Z — CI #291 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43887263116](https://github.com/gulinodesign-maker/EMT/actions/runs/43887263116); avvio 2026-11-16T14:35:11Z UTC; aggiornamento finale 2026-11-16T14:38:32Z UTC; registrazione 2026-11-16T14:38:43+00:00 UTC; evento push.
- **Commit:** [4e60e67fe735](https://github.com/gulinodesign-maker/EMT/commit/4e60e67fe735311ae528f1da68758d8fbe554146); versione **1.0**; build **95**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/CockpitTabs.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_build95_map_concentric.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_landscape_geometry.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_map_contour_build48.py, Tests/verify_map_fade_build47.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43886515367:ATTEMPT:1 -->
### 2026-11-16T14:30:52Z — CI #290 · build-95-map-2pt-concentric-ring · tentativo 1

- **Esecuzione:** [GitHub Actions 43886515367](https://github.com/gulinodesign-maker/EMT/actions/runs/43886515367); avvio 2026-11-16T14:30:52Z UTC; aggiornamento finale 2026-11-16T14:34:30Z UTC; registrazione 2026-11-16T14:34:43+00:00 UTC; evento pull_request.
- **Commit:** [02ffe581756a](https://github.com/gulinodesign-maker/EMT/commit/02ffe581756a4a93effe814189b837e24aecc3db); versione **1.0**; build **95**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_landscape_geometry.py.

<!-- EMT_RUN:43886248948:ATTEMPT:1 -->
### 2026-11-16T14:29:23Z — CI #289 · build-95-map-2pt-concentric-ring · tentativo 1

- **Esecuzione:** [GitHub Actions 43886248948](https://github.com/gulinodesign-maker/EMT/actions/runs/43886248948); avvio 2026-11-16T14:29:23Z UTC; aggiornamento finale 2026-11-16T14:29:54Z UTC; registrazione 2026-11-16T14:30:05+00:00 UTC; evento pull_request.
- **Commit:** [83c98085619f](https://github.com/gulinodesign-maker/EMT/commit/83c98085619f954d79d7cb344b120365cc2135c6); versione **1.0**; build **95**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_cockpit.py.

<!-- EMT_RUN:43886034114:ATTEMPT:1 -->
### 2026-11-16T14:28:09Z — CI #288 · build-95-map-2pt-concentric-ring · tentativo 1

- **Esecuzione:** [GitHub Actions 43886034114](https://github.com/gulinodesign-maker/EMT/actions/runs/43886034114); avvio 2026-11-16T14:28:09Z UTC; aggiornamento finale 2026-11-16T14:28:41Z UTC; registrazione 2026-11-16T14:28:52+00:00 UTC; evento pull_request.
- **Commit:** [defc4405280f](https://github.com/gulinodesign-maker/EMT/commit/defc4405280f3f3167c4ba6428249011b0d23b7e); versione **1.0**; build **95**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_cockpit.py.

<!-- EMT_RUN:43885803302:ATTEMPT:1 -->
### 2026-11-16T14:26:51Z — CI #287 · build-95-map-2pt-concentric-ring · tentativo 1

- **Esecuzione:** [GitHub Actions 43885803302](https://github.com/gulinodesign-maker/EMT/actions/runs/43885803302); avvio 2026-11-16T14:26:51Z UTC; aggiornamento finale 2026-11-16T14:27:21Z UTC; registrazione 2026-11-16T14:27:32+00:00 UTC; evento pull_request.
- **Commit:** [3b081b8995f1](https://github.com/gulinodesign-maker/EMT/commit/3b081b8995f1a49f03e1b49f551052919a6e1c86); versione **1.0**; build **95**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_cockpit.py.

<!-- EMT_RUN:43885530427:ATTEMPT:1 -->
### 2026-11-16T14:25:18Z — CI #286 · build-95-map-2pt-concentric-ring · tentativo 1

- **Esecuzione:** [GitHub Actions 43885530427](https://github.com/gulinodesign-maker/EMT/actions/runs/43885530427); avvio 2026-11-16T14:25:18Z UTC; aggiornamento finale 2026-11-16T14:25:43Z UTC; registrazione 2026-11-16T14:25:59+00:00 UTC; evento pull_request.
- **Commit:** [59d34267c5bf](https://github.com/gulinodesign-maker/EMT/commit/59d34267c5bf1cb3e2bc8b16f01ccd4ea860fa60); versione **1.0**; build **95**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43875659476:ATTEMPT:1 -->
### 2026-11-16T13:25:46Z — CI #285 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43875659476](https://github.com/gulinodesign-maker/EMT/actions/runs/43875659476); avvio 2026-11-16T13:25:46Z UTC; aggiornamento finale 2026-11-16T13:27:13Z UTC; registrazione 2026-11-16T13:27:30+00:00 UTC; evento push.
- **Commit:** [09f5d104e961](https://github.com/gulinodesign-maker/EMT/commit/09f5d104e961daff8a66bfc7b3e34e4b259438cd); versione **1.0**; build **94**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/CockpitTabs.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_build94_preview_dial_geometry.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43875241936:ATTEMPT:1 -->
### 2026-11-16T13:23:09Z — CI #284 · build-94-preview-icons-dial-profile · tentativo 1

- **Esecuzione:** [GitHub Actions 43875241936](https://github.com/gulinodesign-maker/EMT/actions/runs/43875241936); avvio 2026-11-16T13:23:09Z UTC; aggiornamento finale 2026-11-16T13:25:16Z UTC; registrazione 2026-11-16T13:25:28+00:00 UTC; evento pull_request.
- **Commit:** [e69031258fb6](https://github.com/gulinodesign-maker/EMT/commit/e69031258fb6c7092038b13e9eea6f460978f89f); versione **1.0**; build **94**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43871992012:ATTEMPT:1 -->
### 2026-11-16T13:02:21Z — CI #283 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43871992012](https://github.com/gulinodesign-maker/EMT/actions/runs/43871992012); avvio 2026-11-16T13:02:21Z UTC; aggiornamento finale 2026-11-16T13:06:12Z UTC; registrazione 2026-11-16T13:06:26+00:00 UTC; evento push.
- **Commit:** [3984aedf7da9](https://github.com/gulinodesign-maker/EMT/commit/3984aedf7da9ac665019c1a290b0758f3495bb59); versione **1.0**; build **93**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/CockpitTabs.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_build93_geometry_preview.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_landscape_geometry.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43871551413:ATTEMPT:1 -->
### 2026-11-16T12:59:28Z — CI #282 · build-93-cockpit-preview-geometry · tentativo 1

- **Esecuzione:** [GitHub Actions 43871551413](https://github.com/gulinodesign-maker/EMT/actions/runs/43871551413); avvio 2026-11-16T12:59:28Z UTC; aggiornamento finale 2026-11-16T13:01:49Z UTC; registrazione 2026-11-16T13:02:04+00:00 UTC; evento pull_request.
- **Commit:** [768805592b1a](https://github.com/gulinodesign-maker/EMT/commit/768805592b1af30f4d5c90e182c29792846a397d); versione **1.0**; build **93**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_landscape_geometry.py.

<!-- EMT_RUN:43871281049:ATTEMPT:1 -->
### 2026-11-16T12:57:37Z — CI #281 · build-93-cockpit-preview-geometry · tentativo 1

- **Esecuzione:** [GitHub Actions 43871281049](https://github.com/gulinodesign-maker/EMT/actions/runs/43871281049); avvio 2026-11-16T12:57:37Z UTC; aggiornamento finale 2026-11-16T12:58:08Z UTC; registrazione 2026-11-16T12:58:18+00:00 UTC; evento pull_request.
- **Commit:** [0d82f2fe464c](https://github.com/gulinodesign-maker/EMT/commit/0d82f2fe464c4407d24911fe5c32b06650e4cbcf); versione **1.0**; build **93**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_cockpit.py.

<!-- EMT_RUN:43871041741:ATTEMPT:1 -->
### 2026-11-16T12:56:02Z — CI #280 · build-93-cockpit-preview-geometry · tentativo 1

- **Esecuzione:** [GitHub Actions 43871041741](https://github.com/gulinodesign-maker/EMT/actions/runs/43871041741); avvio 2026-11-16T12:56:02Z UTC; aggiornamento finale 2026-11-16T12:56:32Z UTC; registrazione 2026-11-16T12:56:44+00:00 UTC; evento pull_request.
- **Commit:** [2c0c8978c237](https://github.com/gulinodesign-maker/EMT/commit/2c0c8978c23709731c362fd04316f52d01b5fd56); versione **1.0**; build **93**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build91_top_bottom_fades.py.

<!-- EMT_RUN:43870807269:ATTEMPT:1 -->
### 2026-11-16T12:54:31Z — CI #279 · build-93-cockpit-preview-geometry · tentativo 1

- **Esecuzione:** [GitHub Actions 43870807269](https://github.com/gulinodesign-maker/EMT/actions/runs/43870807269); avvio 2026-11-16T12:54:31Z UTC; aggiornamento finale 2026-11-16T12:55:03Z UTC; registrazione 2026-11-16T12:55:13+00:00 UTC; evento pull_request.
- **Commit:** [c514c3122fdb](https://github.com/gulinodesign-maker/EMT/commit/c514c3122fdbe97bbb3a5a4278acd0d0ec0cc716); versione **1.0**; build **93**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build66_symmetry_ring.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build93_geometry_preview.py, Tests/verify_custom_themes_build63.py.

<!-- EMT_RUN:43870495536:ATTEMPT:1 -->
### 2026-11-16T12:52:26Z — CI #278 · build-93-cockpit-preview-geometry · tentativo 1

- **Esecuzione:** [GitHub Actions 43870495536](https://github.com/gulinodesign-maker/EMT/actions/runs/43870495536); avvio 2026-11-16T12:52:26Z UTC; aggiornamento finale 2026-11-16T12:52:50Z UTC; registrazione 2026-11-16T12:53:01+00:00 UTC; evento pull_request.
- **Commit:** [192bbbdbb4f5](https://github.com/gulinodesign-maker/EMT/commit/192bbbdbb4f533516d2ddd369f68f1d616070722); versione **1.0**; build **93**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43861189082:ATTEMPT:1 -->
### 2026-11-16T11:50:03Z — CI #277 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43861189082](https://github.com/gulinodesign-maker/EMT/actions/runs/43861189082); avvio 2026-11-16T11:50:03Z UTC; aggiornamento finale 2026-11-16T11:52:42Z UTC; registrazione 2026-11-16T11:52:53+00:00 UTC; evento push.
- **Commit:** [9a09db3eb272](https://github.com/gulinodesign-maker/EMT/commit/9a09db3eb272e6298681927745c1557f6eaf2356); versione **1.0**; build **92**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitTabs.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_build92_twenty_shades.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43860729581:ATTEMPT:1 -->
### 2026-11-16T11:46:47Z — CI #276 · build-92-color-picker-20-base-shades · tentativo 1

- **Esecuzione:** [GitHub Actions 43860729581](https://github.com/gulinodesign-maker/EMT/actions/runs/43860729581); avvio 2026-11-16T11:46:47Z UTC; aggiornamento finale 2026-11-16T11:49:36Z UTC; registrazione 2026-11-16T11:49:48+00:00 UTC; evento pull_request.
- **Commit:** [0098f423ab63](https://github.com/gulinodesign-maker/EMT/commit/0098f423ab63906b794319c2abbf5aa64d295658); versione **1.0**; build **92**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_custom_themes_build63.py.

<!-- EMT_RUN:43856374450:ATTEMPT:1 -->
### 2026-11-16T11:17:03Z — CI #275 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43856374450](https://github.com/gulinodesign-maker/EMT/actions/runs/43856374450); avvio 2026-11-16T11:17:03Z UTC; aggiornamento finale 2026-11-16T11:18:37Z UTC; registrazione 2026-11-16T11:18:47+00:00 UTC; evento push.
- **Commit:** [4161b3fb6a77](https://github.com/gulinodesign-maker/EMT/commit/4161b3fb6a77121a87acf5bb4a23d601d1be7a58); versione **1.0**; build **91**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/CockpitTabs.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_build91_top_bottom_fades.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43855916659:ATTEMPT:1 -->
### 2026-11-16T11:13:59Z — CI #274 · build-91-top-bottom-fades · tentativo 1

- **Esecuzione:** [GitHub Actions 43855916659](https://github.com/gulinodesign-maker/EMT/actions/runs/43855916659); avvio 2026-11-16T11:13:59Z UTC; aggiornamento finale 2026-11-16T11:16:28Z UTC; registrazione 2026-11-16T11:16:39+00:00 UTC; evento pull_request.
- **Commit:** [a6987611e403](https://github.com/gulinodesign-maker/EMT/commit/a6987611e4036f8945ac8fb0236b55f39aeb8e2b); versione **1.0**; build **91**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_build90_exterior_layer.py.

<!-- EMT_RUN:43855751311:ATTEMPT:1 -->
### 2026-11-16T11:12:54Z — CI #273 · build-91-top-bottom-fades · tentativo 1

- **Esecuzione:** [GitHub Actions 43855751311](https://github.com/gulinodesign-maker/EMT/actions/runs/43855751311); avvio 2026-11-16T11:12:54Z UTC; aggiornamento finale 2026-11-16T11:13:26Z UTC; registrazione 2026-11-16T11:13:36+00:00 UTC; evento pull_request.
- **Commit:** [f5aad50d7cec](https://github.com/gulinodesign-maker/EMT/commit/f5aad50d7cecc629009910ec32ec449589267e6e); versione **1.0**; build **91**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43851843614:ATTEMPT:1 -->
### 2026-11-16T10:46:32Z — CI #272 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43851843614](https://github.com/gulinodesign-maker/EMT/actions/runs/43851843614); avvio 2026-11-16T10:46:32Z UTC; aggiornamento finale 2026-11-16T10:48:01Z UTC; registrazione 2026-11-16T10:48:13+00:00 UTC; evento push.
- **Commit:** [56e66fc4e475](https://github.com/gulinodesign-maker/EMT/commit/56e66fc4e475eec1f53fc2da089c84e18e08f079); versione **1.0**; build **90**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_build90_exterior_layer.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43851420309:ATTEMPT:1 -->
### 2026-11-16T10:43:40Z — CI #271 · build-90-exclude-layer-from-dial-bridge · tentativo 1

- **Esecuzione:** [GitHub Actions 43851420309](https://github.com/gulinodesign-maker/EMT/actions/runs/43851420309); avvio 2026-11-16T10:43:40Z UTC; aggiornamento finale 2026-11-16T10:45:53Z UTC; registrazione 2026-11-16T10:46:05+00:00 UTC; evento pull_request.
- **Commit:** [46fcf8341fb2](https://github.com/gulinodesign-maker/EMT/commit/46fcf8341fb27bcf549eaf4caacdad5c9750fb48); versione **1.0**; build **90**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43848354579:ATTEMPT:1 -->
### 2026-11-16T10:23:12Z — CI #270 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43848354579](https://github.com/gulinodesign-maker/EMT/actions/runs/43848354579); avvio 2026-11-16T10:23:12Z UTC; aggiornamento finale 2026-11-16T10:25:03Z UTC; registrazione 2026-11-16T10:25:12+00:00 UTC; evento push.
- **Commit:** [9beda30a0e42](https://github.com/gulinodesign-maker/EMT/commit/9beda30a0e421e6986ffe514bf4e9b258c4dff2c); versione **1.0**; build **89**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_build89_layer_edges.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43848037898:ATTEMPT:1 -->
### 2026-11-16T10:21:02Z — CI #269 · build-89-topbar-profile-correction · tentativo 1

- **Esecuzione:** [GitHub Actions 43848037898](https://github.com/gulinodesign-maker/EMT/actions/runs/43848037898); avvio 2026-11-16T10:21:02Z UTC; aggiornamento finale 2026-11-16T10:22:50Z UTC; registrazione 2026-11-16T10:23:00+00:00 UTC; evento pull_request.
- **Commit:** [7ef00426bbc5](https://github.com/gulinodesign-maker/EMT/commit/7ef00426bbc53bcb82a0f46797378fe33cb81645); versione **1.0**; build **89**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43845607976:ATTEMPT:1 -->
### 2026-11-16T10:05:07Z — CI #268 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43845607976](https://github.com/gulinodesign-maker/EMT/actions/runs/43845607976); avvio 2026-11-16T10:05:07Z UTC; aggiornamento finale 2026-11-16T10:07:58Z UTC; registrazione 2026-11-16T10:08:09+00:00 UTC; evento push.
- **Commit:** [38ccecf05df8](https://github.com/gulinodesign-maker/EMT/commit/38ccecf05df824d037e29b7c4297115fbfa6ceff); versione **1.0**; build **88**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/CockpitTabs.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43845274220:ATTEMPT:1 -->
### 2026-11-16T10:02:57Z — CI #267 · build-88-topbar-layer-gradient-glow · tentativo 1

- **Esecuzione:** [GitHub Actions 43845274220](https://github.com/gulinodesign-maker/EMT/actions/runs/43845274220); avvio 2026-11-16T10:02:57Z UTC; aggiornamento finale 2026-11-16T10:04:32Z UTC; registrazione 2026-11-16T10:04:48+00:00 UTC; evento pull_request.
- **Commit:** [f0696766e53a](https://github.com/gulinodesign-maker/EMT/commit/f0696766e53aee8e01e8899258879fe4027717b1); versione **1.0**; build **88**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_build68_gradient_layout.py.

<!-- EMT_RUN:43845264828:ATTEMPT:1 -->
### 2026-11-16T10:02:53Z — CI #266 · build-88-topbar-layer-gradient-glow · tentativo 1

- **Esecuzione:** [GitHub Actions 43845264828](https://github.com/gulinodesign-maker/EMT/actions/runs/43845264828); avvio 2026-11-16T10:02:53Z UTC; aggiornamento finale 2026-11-16T10:03:25Z UTC; registrazione 2026-11-16T10:03:34+00:00 UTC; evento pull_request.
- **Commit:** [f4942aecdfe8](https://github.com/gulinodesign-maker/EMT/commit/f4942aecdfe8a1f69d98e24140d12c16e5a38392); versione **1.0**; build **88**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build69_filled_areas_profile.py.

<!-- EMT_RUN:43845112208:ATTEMPT:1 -->
### 2026-11-16T10:01:51Z — CI #265 · build-88-topbar-layer-gradient-glow · tentativo 1

- **Esecuzione:** [GitHub Actions 43845112208](https://github.com/gulinodesign-maker/EMT/actions/runs/43845112208); avvio 2026-11-16T10:01:51Z UTC; aggiornamento finale 2026-11-16T10:02:27Z UTC; registrazione 2026-11-16T10:02:36+00:00 UTC; evento pull_request.
- **Commit:** [9950e0f8bae7](https://github.com/gulinodesign-maker/EMT/commit/9950e0f8bae7414434fe5914c5446baf181ece38); versione **1.0**; build **88**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43832957576:ATTEMPT:1 -->
### 2026-11-16T08:39:06Z — CI #264 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43832957576](https://github.com/gulinodesign-maker/EMT/actions/runs/43832957576); avvio 2026-11-16T08:39:06Z UTC; aggiornamento finale 2026-11-16T08:41:57Z UTC; registrazione 2026-11-16T08:42:09+00:00 UTC; evento push.
- **Commit:** [0056f018e39d](https://github.com/gulinodesign-maker/EMT/commit/0056f018e39d2f6d91c0906322eb4b1262e00295); versione **1.0**; build **87**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_build87_gray_horizontal_power.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_landscape_geometry.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43832650763:ATTEMPT:1 -->
### 2026-11-16T08:36:50Z — CI #263 · build-87-gray-contours-horizontal-power · tentativo 1

- **Esecuzione:** [GitHub Actions 43832650763](https://github.com/gulinodesign-maker/EMT/actions/runs/43832650763); avvio 2026-11-16T08:36:50Z UTC; aggiornamento finale 2026-11-16T08:38:32Z UTC; registrazione 2026-11-16T08:38:43+00:00 UTC; evento pull_request.
- **Commit:** [a508adefd997](https://github.com/gulinodesign-maker/EMT/commit/a508adefd9976072f0d7fb0eb2bcfbb6cd2b4768); versione **1.0**; build **87**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_cockpit.py.

<!-- EMT_RUN:43832458117:ATTEMPT:1 -->
### 2026-11-16T08:35:27Z — CI #262 · build-87-gray-contours-horizontal-power · tentativo 1

- **Esecuzione:** [GitHub Actions 43832458117](https://github.com/gulinodesign-maker/EMT/actions/runs/43832458117); avvio 2026-11-16T08:35:27Z UTC; aggiornamento finale 2026-11-16T08:36:18Z UTC; registrazione 2026-11-16T08:36:28+00:00 UTC; evento pull_request.
- **Commit:** [7fd78a05ebf8](https://github.com/gulinodesign-maker/EMT/commit/7fd78a05ebf820839136d037eb82a644011dda1d); versione **1.0**; build **87**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build87_gray_horizontal_power.py.

<!-- EMT_RUN:43832314411:ATTEMPT:1 -->
### 2026-11-16T08:34:26Z — CI #261 · build-87-gray-contours-horizontal-power · tentativo 1

- **Esecuzione:** [GitHub Actions 43832314411](https://github.com/gulinodesign-maker/EMT/actions/runs/43832314411); avvio 2026-11-16T08:34:26Z UTC; aggiornamento finale 2026-11-16T08:35:07Z UTC; registrazione 2026-11-16T08:35:17+00:00 UTC; evento pull_request.
- **Commit:** [5e2f03bb1c4b](https://github.com/gulinodesign-maker/EMT/commit/5e2f03bb1c4b2ec055f7b73bdfa23dd1816caff9); versione **1.0**; build **87**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build85_left_topbar_off.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py.

<!-- EMT_RUN:43828068117:ATTEMPT:1 -->
### 2026-11-16T08:02:10Z — CI #260 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43828068117](https://github.com/gulinodesign-maker/EMT/actions/runs/43828068117); avvio 2026-11-16T08:02:10Z UTC; aggiornamento finale 2026-11-16T08:05:09Z UTC; registrazione 2026-11-16T08:05:26+00:00 UTC; evento push.
- **Commit:** [dfb7c394c5bb](https://github.com/gulinodesign-maker/EMT/commit/dfb7c394c5bb01bdcbe9bb730b60415f8185c7d0); versione **1.0**; build **86**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_build86_single_kw_bridge.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_landscape_geometry.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_map_contour_build48.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43827641996:ATTEMPT:1 -->
### 2026-11-16T07:58:52Z — CI #259 · build-86-single-kw-shorter-bridge · tentativo 1

- **Esecuzione:** [GitHub Actions 43827641996](https://github.com/gulinodesign-maker/EMT/actions/runs/43827641996); avvio 2026-11-16T07:58:52Z UTC; aggiornamento finale 2026-11-16T08:01:45Z UTC; registrazione 2026-11-16T08:01:55+00:00 UTC; evento pull_request.
- **Commit:** [5276d3bac02c](https://github.com/gulinodesign-maker/EMT/commit/5276d3bac02c1074ee87c009faf7d541909f39a0); versione **1.0**; build **86**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_build86_single_kw_bridge.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py.

<!-- EMT_RUN:43757412829:ATTEMPT:1 -->
### 2026-11-15T20:19:25Z — CI #258 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43757412829](https://github.com/gulinodesign-maker/EMT/actions/runs/43757412829); avvio 2026-11-15T20:19:25Z UTC; aggiornamento finale 2026-11-15T20:21:38Z UTC; registrazione 2026-11-15T20:21:48+00:00 UTC; evento push.
- **Commit:** [32c08831d276](https://github.com/gulinodesign-maker/EMT/commit/32c08831d2761d7be79dbb0795ecf80ee1370d01); versione **1.0**; build **85**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43757071893:ATTEMPT:1 -->
### 2026-11-15T20:15:51Z — CI #257 · build-85-remove-left-gray-topbar · tentativo 1

- **Esecuzione:** [GitHub Actions 43757071893](https://github.com/gulinodesign-maker/EMT/actions/runs/43757071893); avvio 2026-11-15T20:15:51Z UTC; aggiornamento finale 2026-11-15T20:19:05Z UTC; registrazione 2026-11-15T20:19:12+00:00 UTC; evento pull_request.
- **Commit:** [db9a575421bb](https://github.com/gulinodesign-maker/EMT/commit/db9a575421bb19c707460305522a1552d38eae6e); versione **1.0**; build **85**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build85_left_topbar_off.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43750388207:ATTEMPT:1 -->
### 2026-11-15T19:05:01Z — CI #256 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43750388207](https://github.com/gulinodesign-maker/EMT/actions/runs/43750388207); avvio 2026-11-15T19:05:01Z UTC; aggiornamento finale 2026-11-15T19:07:29Z UTC; registrazione 2026-11-15T19:07:38+00:00 UTC; evento push.
- **Commit:** [d0c7118ae129](https://github.com/gulinodesign-maker/EMT/commit/d0c7118ae129c235d8c78185dc9cb99d85fab8b3); versione **1.0**; build **84**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build83_restore_81.py, Tests/verify_build84_left_topbar_off.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43750106560:ATTEMPT:1 -->
### 2026-11-15T19:02:13Z — CI #255 · build-84-remove-left-topbar-neon · tentativo 1

- **Esecuzione:** [GitHub Actions 43750106560](https://github.com/gulinodesign-maker/EMT/actions/runs/43750106560); avvio 2026-11-15T19:02:13Z UTC; aggiornamento finale 2026-11-15T19:04:30Z UTC; registrazione 2026-11-15T19:04:41+00:00 UTC; evento pull_request.
- **Commit:** [d77836d53a95](https://github.com/gulinodesign-maker/EMT/commit/d77836d53a959e06ed6defac822c132f2a6f8453); versione **1.0**; build **84**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build83_restore_81.py, Tests/verify_build84_left_topbar_off.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43739949152:ATTEMPT:1 -->
### 2026-11-15T17:14:09Z — CI #254 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43739949152](https://github.com/gulinodesign-maker/EMT/actions/runs/43739949152); avvio 2026-11-15T17:14:09Z UTC; aggiornamento finale 2026-11-15T17:16:20Z UTC; registrazione 2026-11-15T17:16:30+00:00 UTC; evento push.
- **Commit:** [ce2b1e33695d](https://github.com/gulinodesign-maker/EMT/commit/ce2b1e33695de2c7968c292a8f444f582b868485); versione **1.0**; build **83**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/EcojumboRootView.swift, Ecojumbo/Views/OtherViews.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build82_layered_power_cockpit.py, Tests/verify_build83_restore_81.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_landscape_geometry.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43739653928:ATTEMPT:1 -->
### 2026-11-15T17:10:58Z — CI #253 · build-83-restore-81 · tentativo 1

- **Esecuzione:** [GitHub Actions 43739653928](https://github.com/gulinodesign-maker/EMT/actions/runs/43739653928); avvio 2026-11-15T17:10:58Z UTC; aggiornamento finale 2026-11-15T17:13:48Z UTC; registrazione 2026-11-15T17:13:57+00:00 UTC; evento pull_request.
- **Commit:** [a6ec8cfc796f](https://github.com/gulinodesign-maker/EMT/commit/a6ec8cfc796f9ede6adf43e2117ab5a1804df18f); versione **1.0**; build **83**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py.

<!-- EMT_RUN:43739318732:ATTEMPT:1 -->
### 2026-11-15T17:07:29Z — CI #252 · build-83-restore-81 · tentativo 1

- **Esecuzione:** [GitHub Actions 43739318732](https://github.com/gulinodesign-maker/EMT/actions/runs/43739318732); avvio 2026-11-15T17:07:29Z UTC; aggiornamento finale 2026-11-15T17:07:54Z UTC; registrazione 2026-11-15T17:08:04+00:00 UTC; evento pull_request.
- **Commit:** [1f3ecc7823ad](https://github.com/gulinodesign-maker/EMT/commit/1f3ecc7823ade13f6ddede260c39bb9a453c9c88); versione **1.0**; build **83**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/EcojumboRootView.swift, Ecojumbo/Views/OtherViews.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build82_layered_power_cockpit.py, Tests/verify_build83_restore_81.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_landscape_geometry.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43737774133:ATTEMPT:1 -->
### 2026-11-15T16:50:59Z — CI #251 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43737774133](https://github.com/gulinodesign-maker/EMT/actions/runs/43737774133); avvio 2026-11-15T16:50:59Z UTC; aggiornamento finale 2026-11-15T16:53:27Z UTC; registrazione 2026-11-15T16:53:35+00:00 UTC; evento push.
- **Commit:** [0b77ab6d79a7](https://github.com/gulinodesign-maker/EMT/commit/0b77ab6d79a747da91a31fd5a81f9a876a9ac958); versione **1.0**; build **82**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/EcojumboRootView.swift, Ecojumbo/Views/OtherViews.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build81_restore_76.py, Tests/verify_build82_layered_power_cockpit.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_landscape_geometry.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43737389403:ATTEMPT:1 -->
### 2026-11-15T16:46:52Z — CI #250 · build-82-layered-glass-power-scales · tentativo 1

- **Esecuzione:** [GitHub Actions 43737389403](https://github.com/gulinodesign-maker/EMT/actions/runs/43737389403); avvio 2026-11-15T16:46:52Z UTC; aggiornamento finale 2026-11-15T16:50:20Z UTC; registrazione 2026-11-15T16:50:32+00:00 UTC; evento pull_request.
- **Commit:** [f104b1714d64](https://github.com/gulinodesign-maker/EMT/commit/f104b1714d6459b08119fa0605e0c03868cd7b28); versione **1.0**; build **82**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_odo_reset_51.py.

<!-- EMT_RUN:43737266752:ATTEMPT:1 -->
### 2026-11-15T16:45:33Z — CI #249 · build-82-layered-glass-power-scales · tentativo 1

- **Esecuzione:** [GitHub Actions 43737266752](https://github.com/gulinodesign-maker/EMT/actions/runs/43737266752); avvio 2026-11-15T16:45:33Z UTC; aggiornamento finale 2026-11-15T16:46:05Z UTC; registrazione 2026-11-15T16:46:16+00:00 UTC; evento pull_request.
- **Commit:** [4144c38d9665](https://github.com/gulinodesign-maker/EMT/commit/4144c38d9665e3c9ca5c2926bb290ba4c38a0840); versione **1.0**; build **82**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_minimal_navigation_build59.py.

<!-- EMT_RUN:43737169018:ATTEMPT:1 -->
### 2026-11-15T16:44:33Z — CI #248 · build-82-layered-glass-power-scales · tentativo 1

- **Esecuzione:** [GitHub Actions 43737169018](https://github.com/gulinodesign-maker/EMT/actions/runs/43737169018); avvio 2026-11-15T16:44:33Z UTC; aggiornamento finale 2026-11-15T16:45:01Z UTC; registrazione 2026-11-15T16:45:09+00:00 UTC; evento pull_request.
- **Commit:** [d964146200f0](https://github.com/gulinodesign-maker/EMT/commit/d964146200f0e3637c0202f535a3c7d7ef063dc1); versione **1.0**; build **82**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_landscape_geometry.py, Tests/verify_speed_font_build53.py.

<!-- EMT_RUN:43737010759:ATTEMPT:1 -->
### 2026-11-15T16:42:48Z — CI #247 · build-82-layered-glass-power-scales · tentativo 1

- **Esecuzione:** [GitHub Actions 43737010759](https://github.com/gulinodesign-maker/EMT/actions/runs/43737010759); avvio 2026-11-15T16:42:48Z UTC; aggiornamento finale 2026-11-15T16:43:23Z UTC; registrazione 2026-11-15T16:43:34+00:00 UTC; evento pull_request.
- **Commit:** [49c2a8c75bff](https://github.com/gulinodesign-maker/EMT/commit/49c2a8c75bff82f944a734cc9b9c7ec50f453d01); versione **1.0**; build **82**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_cockpit.py.

<!-- EMT_RUN:43736893314:ATTEMPT:1 -->
### 2026-11-15T16:41:31Z — CI #246 · build-82-layered-glass-power-scales · tentativo 1

- **Esecuzione:** [GitHub Actions 43736893314](https://github.com/gulinodesign-maker/EMT/actions/runs/43736893314); avvio 2026-11-15T16:41:31Z UTC; aggiornamento finale 2026-11-15T16:41:54Z UTC; registrazione 2026-11-15T16:42:08+00:00 UTC; evento pull_request.
- **Commit:** [baf6274a5223](https://github.com/gulinodesign-maker/EMT/commit/baf6274a5223598de6039e113b95158284fb4853); versione **1.0**; build **82**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_cockpit.py.

<!-- EMT_RUN:43736746482:ATTEMPT:1 -->
### 2026-11-15T16:40:01Z — CI #245 · build-82-layered-glass-power-scales · tentativo 1

- **Esecuzione:** [GitHub Actions 43736746482](https://github.com/gulinodesign-maker/EMT/actions/runs/43736746482); avvio 2026-11-15T16:40:01Z UTC; aggiornamento finale 2026-11-15T16:40:30Z UTC; registrazione 2026-11-15T16:40:39+00:00 UTC; evento pull_request.
- **Commit:** [dc8d95736790](https://github.com/gulinodesign-maker/EMT/commit/dc8d95736790fdbf04c17c3016bb82dcd9510171); versione **1.0**; build **82**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build66_symmetry_ring.py.

<!-- EMT_RUN:43736565284:ATTEMPT:1 -->
### 2026-11-15T16:38:00Z — CI #244 · build-82-layered-glass-power-scales · tentativo 1

- **Esecuzione:** [GitHub Actions 43736565284](https://github.com/gulinodesign-maker/EMT/actions/runs/43736565284); avvio 2026-11-15T16:38:00Z UTC; aggiornamento finale 2026-11-15T16:38:29Z UTC; registrazione 2026-11-15T16:38:37+00:00 UTC; evento pull_request.
- **Commit:** [d46e70851182](https://github.com/gulinodesign-maker/EMT/commit/d46e708511826af01b3e2bc0846fae55233d1661); versione **1.0**; build **82**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43640050702:ATTEMPT:1 -->
### 2026-11-14T20:55:35Z — CI #243 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43640050702](https://github.com/gulinodesign-maker/EMT/actions/runs/43640050702); avvio 2026-11-14T20:55:35Z UTC; aggiornamento finale 2026-11-14T20:58:45Z UTC; registrazione 2026-11-14T20:58:55+00:00 UTC; evento push.
- **Commit:** [957327595640](https://github.com/gulinodesign-maker/EMT/commit/95732759564074fec15d71bacb4f2416a4a60b82); versione **1.0**; build **81**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build77_internal_power_dial.py, Tests/verify_build78_unified_scale.py, Tests/verify_build79_power_below_bridge.py, Tests/verify_build80_clean_power_tachometer.py, Tests/verify_build81_restore_76.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_landscape_geometry.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_map_contour_build48.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43639827805:ATTEMPT:1 -->
### 2026-11-14T20:52:58Z — CI #242 · build-81-restore-build-76 · tentativo 1

- **Esecuzione:** [GitHub Actions 43639827805](https://github.com/gulinodesign-maker/EMT/actions/runs/43639827805); avvio 2026-11-14T20:52:58Z UTC; aggiornamento finale 2026-11-14T20:55:17Z UTC; registrazione 2026-11-14T20:55:28+00:00 UTC; evento pull_request.
- **Commit:** [627ea3e6d5e0](https://github.com/gulinodesign-maker/EMT/commit/627ea3e6d5e042ebd3506ba926f4209faab0c03e); versione **1.0**; build **81**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_build81_restore_76.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43627659577:ATTEMPT:1 -->
### 2026-11-14T18:37:44Z — CI #240 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43627659577](https://github.com/gulinodesign-maker/EMT/actions/runs/43627659577); avvio 2026-11-14T18:37:44Z UTC; aggiornamento finale 2026-11-14T18:49:59Z UTC; registrazione 2026-11-14T18:50:09+00:00 UTC; evento pull_request.
- **Commit:** [2354b5ec44f7](https://github.com/gulinodesign-maker/EMT/commit/2354b5ec44f72749fe8c3f62ef70d21f658e1508); versione **1.0**; build **80**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_battery_rail_range49.py.

<!-- EMT_RUN:43627833374:ATTEMPT:1 -->
### 2026-11-14T18:39:39Z — CI #241 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43627833374](https://github.com/gulinodesign-maker/EMT/actions/runs/43627833374); avvio 2026-11-14T18:39:39Z UTC; aggiornamento finale 2026-11-14T18:40:15Z UTC; registrazione 2026-11-14T18:40:25+00:00 UTC; evento pull_request.
- **Commit:** [4255ed193e31](https://github.com/gulinodesign-maker/EMT/commit/4255ed193e315b723191b7193896e601278c3dd4); versione **1.0**; build **80**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/EMTMaterialSystem.swift.

<!-- EMT_RUN:43625891053:ATTEMPT:1 -->
### 2026-11-14T18:18:48Z — CI #235 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43625891053](https://github.com/gulinodesign-maker/EMT/actions/runs/43625891053); avvio 2026-11-14T18:18:48Z UTC; aggiornamento finale 2026-11-14T18:35:11Z UTC; registrazione 2026-11-14T18:35:21+00:00 UTC; evento pull_request.
- **Commit:** [fb644417e00a](https://github.com/gulinodesign-maker/EMT/commit/fb644417e00ac617c923bb966d74e513533ae81c); versione **1.0**; build **80**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** .github/workflows/ios-build.yml.

<!-- EMT_RUN:43627277751:ATTEMPT:1 -->
### 2026-11-14T18:33:39Z — CI #239 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43627277751](https://github.com/gulinodesign-maker/EMT/actions/runs/43627277751); avvio 2026-11-14T18:33:39Z UTC; aggiornamento finale 2026-11-14T18:34:01Z UTC; registrazione 2026-11-14T18:34:09+00:00 UTC; evento pull_request.
- **Commit:** [6111be326f59](https://github.com/gulinodesign-maker/EMT/commit/6111be326f59eead7604c63c6e44082ddf5022a6); versione **1.0**; build **80**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/EcojumboRootView.swift, Tests/verify_build60_setup_navigation.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_cockpit.py, Tests/verify_landscape_geometry.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py.

<!-- EMT_RUN:43625358959:ATTEMPT:1 -->
### 2026-11-14T18:13:13Z — CI #234 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43625358959](https://github.com/gulinodesign-maker/EMT/actions/runs/43625358959); avvio 2026-11-14T18:13:13Z UTC; aggiornamento finale 2026-11-14T18:25:25Z UTC; registrazione 2026-11-14T18:25:34+00:00 UTC; evento pull_request.
- **Commit:** [47010a7d9714](https://github.com/gulinodesign-maker/EMT/commit/47010a7d971440d79aece7035c439bc48457826b); versione **1.0**; build **80**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** .github/workflows/ios-build.yml.

<!-- EMT_RUN:43625143466:ATTEMPT:1 -->
### 2026-11-14T18:10:55Z — CI #233 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43625143466](https://github.com/gulinodesign-maker/EMT/actions/runs/43625143466); avvio 2026-11-14T18:10:55Z UTC; aggiornamento finale 2026-11-14T18:24:18Z UTC; registrazione 2026-11-14T18:24:32+00:00 UTC; evento pull_request.
- **Commit:** [9ce877551dc3](https://github.com/gulinodesign-maker/EMT/commit/9ce877551dc34efb7a4d9395491855ec99b2053f); versione **1.0**; build **80**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo/Views/CockpitComponents.swift.

<!-- EMT_RUN:43626190949:ATTEMPT:1 -->
### 2026-11-14T18:21:58Z — CI #237 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43626190949](https://github.com/gulinodesign-maker/EMT/actions/runs/43626190949); avvio 2026-11-14T18:21:58Z UTC; aggiornamento finale 2026-11-14T18:22:22Z UTC; registrazione 2026-11-14T18:22:33+00:00 UTC; evento pull_request.
- **Commit:** [466cac5d7dcf](https://github.com/gulinodesign-maker/EMT/commit/466cac5d7dcf0deced542353c219fc9501a398dd); versione **1.0**; build **80**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_landscape_geometry.py.

<!-- EMT_RUN:43624604755:ATTEMPT:1 -->
### 2026-11-14T18:05:09Z — CI #231 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43624604755](https://github.com/gulinodesign-maker/EMT/actions/runs/43624604755); avvio 2026-11-14T18:05:09Z UTC; aggiornamento finale 2026-11-14T18:22:04Z UTC; registrazione 2026-11-14T18:22:13+00:00 UTC; evento pull_request.
- **Commit:** [86a970dbc839](https://github.com/gulinodesign-maker/EMT/commit/86a970dbc839db10be5d44aca0ca2163eacfbf22); versione **1.0**; build **80**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** .github/workflows/ios-build.yml.

<!-- EMT_RUN:43626116939:ATTEMPT:1 -->
### 2026-11-14T18:21:09Z — CI #236 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43626116939](https://github.com/gulinodesign-maker/EMT/actions/runs/43626116939); avvio 2026-11-14T18:21:09Z UTC; aggiornamento finale 2026-11-14T18:21:56Z UTC; registrazione 2026-11-14T18:22:04+00:00 UTC; evento pull_request.
- **Commit:** [9d4242cbf376](https://github.com/gulinodesign-maker/EMT/commit/9d4242cbf376c64a7c0b64952df5ac1c2485cc20); versione **1.0**; build **80**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Ecojumbo/Views/CockpitComponents.swift.

<!-- EMT_RUN:43624777261:ATTEMPT:1 -->
### 2026-11-14T18:07:01Z — CI #232 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43624777261](https://github.com/gulinodesign-maker/EMT/actions/runs/43624777261); avvio 2026-11-14T18:07:01Z UTC; aggiornamento finale 2026-11-14T18:16:04Z UTC; registrazione 2026-11-14T18:16:14+00:00 UTC; evento pull_request.
- **Commit:** [73133f8dcf00](https://github.com/gulinodesign-maker/EMT/commit/73133f8dcf001181acc49de12d920af590442a66); versione **1.0**; build **80**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** .github/workflows/ios-build.yml.

<!-- EMT_RUN:43624285171:ATTEMPT:1 -->
### 2026-11-14T18:01:41Z — CI #230 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43624285171](https://github.com/gulinodesign-maker/EMT/actions/runs/43624285171); avvio 2026-11-14T18:01:41Z UTC; aggiornamento finale 2026-11-14T18:13:26Z UTC; registrazione 2026-11-14T18:13:35+00:00 UTC; evento pull_request.
- **Commit:** [7ba0e9d73b67](https://github.com/gulinodesign-maker/EMT/commit/7ba0e9d73b67172b140d553ee6701a7214b57d4f); versione **1.0**; build **80**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo/Views/EMTMaterialSystem.swift.

<!-- EMT_RUN:43624098058:ATTEMPT:1 -->
### 2026-11-14T17:59:51Z — CI #229 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43624098058](https://github.com/gulinodesign-maker/EMT/actions/runs/43624098058); avvio 2026-11-14T17:59:51Z UTC; aggiornamento finale 2026-11-14T18:01:37Z UTC; registrazione 2026-11-14T18:01:48+00:00 UTC; evento pull_request.
- **Commit:** [27fdf774fda9](https://github.com/gulinodesign-maker/EMT/commit/27fdf774fda93e14e5e2b0cd8574dece476dd0ab); versione **1.0**; build **80**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **fase riuscita, workflow complessivo failure**; Test protocollo JK Bluetooth (sola lettura): **fase riuscita, workflow complessivo failure**; Test barre dinamiche: **fase riuscita, workflow complessivo failure**.
- **Compilazione simulatore:** **FAILURE**.
- **Errori rilevati:** Compila app per simulatore iOS (senza firma Apple). Dettagli nei log GitHub.
- **File modificati nel commit:** tools/compare_visual_reference.py.

<!-- EMT_RUN:43624002421:ATTEMPT:1 -->
### 2026-11-14T17:58:44Z — CI #228 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43624002421](https://github.com/gulinodesign-maker/EMT/actions/runs/43624002421); avvio 2026-11-14T17:58:44Z UTC; aggiornamento finale 2026-11-14T18:00:02Z UTC; registrazione 2026-11-14T18:00:11+00:00 UTC; evento pull_request.
- **Commit:** [33458b68d20e](https://github.com/gulinodesign-maker/EMT/commit/33458b68d20e55a1d7abb4d6126739e4c6f4fda4); versione **1.0**; build **80**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **fase riuscita, workflow complessivo failure**; Test protocollo JK Bluetooth (sola lettura): **fase riuscita, workflow complessivo failure**; Test barre dinamiche: **fase riuscita, workflow complessivo failure**.
- **Compilazione simulatore:** **FAILURE**.
- **Errori rilevati:** Compila app per simulatore iOS (senza firma Apple). Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_cockpit.py.

<!-- EMT_RUN:43623935579:ATTEMPT:1 -->
### 2026-11-14T17:57:57Z — CI #226 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43623935579](https://github.com/gulinodesign-maker/EMT/actions/runs/43623935579); avvio 2026-11-14T17:57:57Z UTC; aggiornamento finale 2026-11-14T17:58:28Z UTC; registrazione 2026-11-14T17:58:37+00:00 UTC; evento pull_request.
- **Commit:** [17986c436e1b](https://github.com/gulinodesign-maker/EMT/commit/17986c436e1baf88ccab49869c6a41ab50065bf1); versione **1.0**; build **80**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_landscape_geometry.py.

<!-- EMT_RUN:43623874409:ATTEMPT:1 -->
### 2026-11-14T17:57:15Z — CI #225 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43623874409](https://github.com/gulinodesign-maker/EMT/actions/runs/43623874409); avvio 2026-11-14T17:57:15Z UTC; aggiornamento finale 2026-11-14T17:57:44Z UTC; registrazione 2026-11-14T17:57:54+00:00 UTC; evento pull_request.
- **Commit:** [795681634418](https://github.com/gulinodesign-maker/EMT/commit/7956816344186593f2ba3bf4590b2f3df7241df0); versione **1.0**; build **80**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_secondary_telemetry50.py.

<!-- EMT_RUN:43623863857:ATTEMPT:1 -->
### 2026-11-14T17:57:07Z — CI #224 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43623863857](https://github.com/gulinodesign-maker/EMT/actions/runs/43623863857); avvio 2026-11-14T17:57:07Z UTC; aggiornamento finale 2026-11-14T17:57:31Z UTC; registrazione 2026-11-14T17:57:41+00:00 UTC; evento pull_request.
- **Commit:** [0f87fb0f12c5](https://github.com/gulinodesign-maker/EMT/commit/0f87fb0f12c5ff36ed03311ac0f15a85421738c3); versione **1.0**; build **80**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_custom_themes_build64.py.

<!-- EMT_RUN:43623813810:ATTEMPT:1 -->
### 2026-11-14T17:56:33Z — CI #223 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43623813810](https://github.com/gulinodesign-maker/EMT/actions/runs/43623813810); avvio 2026-11-14T17:56:33Z UTC; aggiornamento finale 2026-11-14T17:56:52Z UTC; registrazione 2026-11-14T17:57:16+00:00 UTC; evento pull_request.
- **Commit:** [83581d82491c](https://github.com/gulinodesign-maker/EMT/commit/83581d82491ca4df70cb7f1c0114e66eeb4bdaf0); versione **1.0**; build **80**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Ecojumbo/Views/CockpitComponents.swift.

<!-- EMT_RUN:43623768890:ATTEMPT:1 -->
### 2026-11-14T17:56:02Z — CI #222 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43623768890](https://github.com/gulinodesign-maker/EMT/actions/runs/43623768890); avvio 2026-11-14T17:56:02Z UTC; aggiornamento finale 2026-11-14T17:56:49Z UTC; registrazione 2026-11-14T17:57:00+00:00 UTC; evento pull_request.
- **Commit:** [bd22198f0537](https://github.com/gulinodesign-maker/EMT/commit/bd22198f0537b7eeb9122dee803e2fd3721eee4e); versione **1.0**; build **80**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_telemetry_dock_build62.py.

<!-- EMT_RUN:43623763161:ATTEMPT:1 -->
### 2026-11-14T17:55:58Z — CI #221 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43623763161](https://github.com/gulinodesign-maker/EMT/actions/runs/43623763161); avvio 2026-11-14T17:55:58Z UTC; aggiornamento finale 2026-11-14T17:56:26Z UTC; registrazione 2026-11-14T17:56:35+00:00 UTC; evento pull_request.
- **Commit:** [0c5d9944bac1](https://github.com/gulinodesign-maker/EMT/commit/0c5d9944bac14f52c5325d7103a4b69007451851); versione **1.0**; build **80**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build66_symmetry_ring.py.

<!-- EMT_RUN:43623636299:ATTEMPT:1 -->
### 2026-11-14T17:54:32Z — CI #220 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43623636299](https://github.com/gulinodesign-maker/EMT/actions/runs/43623636299); avvio 2026-11-14T17:54:32Z UTC; aggiornamento finale 2026-11-14T17:55:03Z UTC; registrazione 2026-11-14T17:55:12+00:00 UTC; evento pull_request.
- **Commit:** [0eb6506865bf](https://github.com/gulinodesign-maker/EMT/commit/0eb6506865bfd180a0c1b3bc4bd4292ce5aa479b); versione **1.0**; build **80**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** .github/workflows/ios-build.yml.

<!-- EMT_RUN:43623542623:ATTEMPT:1 -->
### 2026-11-14T17:53:28Z — CI #219 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43623542623](https://github.com/gulinodesign-maker/EMT/actions/runs/43623542623); avvio 2026-11-14T17:53:28Z UTC; aggiornamento finale 2026-11-14T17:53:58Z UTC; registrazione 2026-11-14T17:54:11+00:00 UTC; evento pull_request.
- **Commit:** [995107f71073](https://github.com/gulinodesign-maker/EMT/commit/995107f7107355274f48d170f4d7f8d34cf41533); versione **1.0**; build **80**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build65_ui.py.

<!-- EMT_RUN:43623469026:ATTEMPT:1 -->
### 2026-11-14T17:52:39Z — CI #216 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43623469026](https://github.com/gulinodesign-maker/EMT/actions/runs/43623469026); avvio 2026-11-14T17:52:39Z UTC; aggiornamento finale 2026-11-14T17:53:53Z UTC; registrazione 2026-11-14T17:54:02+00:00 UTC; evento pull_request.
- **Commit:** [d40aeba7e3fd](https://github.com/gulinodesign-maker/EMT/commit/d40aeba7e3fd5cf7985d69b871333dce005788f5); versione **1.0**; build **80**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build77_internal_power_dial.py.

<!-- EMT_RUN:43623475752:ATTEMPT:1 -->
### 2026-11-14T17:52:44Z — CI #217 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43623475752](https://github.com/gulinodesign-maker/EMT/actions/runs/43623475752); avvio 2026-11-14T17:52:44Z UTC; aggiornamento finale 2026-11-14T17:53:12Z UTC; registrazione 2026-11-14T17:53:27+00:00 UTC; evento pull_request.
- **Commit:** [4cb172a8733a](https://github.com/gulinodesign-maker/EMT/commit/4cb172a8733a7a6d2c7fa776b751304efabefa74); versione **1.0**; build **80**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build79_power_below_bridge.py.

<!-- EMT_RUN:43623481988:ATTEMPT:1 -->
### 2026-11-14T17:52:48Z — CI #218 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43623481988](https://github.com/gulinodesign-maker/EMT/actions/runs/43623481988); avvio 2026-11-14T17:52:48Z UTC; aggiornamento finale 2026-11-14T17:53:07Z UTC; registrazione 2026-11-14T17:53:17+00:00 UTC; evento pull_request.
- **Commit:** [f404023c24f8](https://github.com/gulinodesign-maker/EMT/commit/f404023c24f8fed0730fe45b17e1f546d08b8e30); versione **1.0**; build **80**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build80_clean_power_tachometer.py.

<!-- EMT_RUN:43623426343:ATTEMPT:1 -->
### 2026-11-14T17:52:10Z — CI #215 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43623426343](https://github.com/gulinodesign-maker/EMT/actions/runs/43623426343); avvio 2026-11-14T17:52:10Z UTC; aggiornamento finale 2026-11-14T17:52:57Z UTC; registrazione 2026-11-14T17:53:06+00:00 UTC; evento pull_request.
- **Commit:** [0d56b0c485e0](https://github.com/gulinodesign-maker/EMT/commit/0d56b0c485e052fa8bf68890f4ee377b76300e4e); versione **1.0**; build **80**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build75_metal_topbar_speed_shadow.py.

<!-- EMT_RUN:43623418154:ATTEMPT:1 -->
### 2026-11-14T17:52:05Z — CI #214 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43623418154](https://github.com/gulinodesign-maker/EMT/actions/runs/43623418154); avvio 2026-11-14T17:52:05Z UTC; aggiornamento finale 2026-11-14T17:52:45Z UTC; registrazione 2026-11-14T17:52:53+00:00 UTC; evento pull_request.
- **Commit:** [0fc6164cfdfa](https://github.com/gulinodesign-maker/EMT/commit/0fc6164cfdfa9a71ca31c1736b7d58a615403202); versione **1.0**; build **80**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build73_settings_glow_speed.py.

<!-- EMT_RUN:43623357167:ATTEMPT:1 -->
### 2026-11-14T17:51:23Z — CI #212 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43623357167](https://github.com/gulinodesign-maker/EMT/actions/runs/43623357167); avvio 2026-11-14T17:51:23Z UTC; aggiornamento finale 2026-11-14T17:52:00Z UTC; registrazione 2026-11-14T17:52:19+00:00 UTC; evento pull_request.
- **Commit:** [9782a2fa4036](https://github.com/gulinodesign-maker/EMT/commit/9782a2fa4036ef8a3dc0452509162325a6bb5b6a); versione **1.0**; build **80**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build69_filled_areas_profile.py.

<!-- EMT_RUN:43623363294:ATTEMPT:1 -->
### 2026-11-14T17:51:28Z — CI #213 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43623363294](https://github.com/gulinodesign-maker/EMT/actions/runs/43623363294); avvio 2026-11-14T17:51:28Z UTC; aggiornamento finale 2026-11-14T17:51:58Z UTC; registrazione 2026-11-14T17:52:09+00:00 UTC; evento pull_request.
- **Commit:** [f5a8f5ded298](https://github.com/gulinodesign-maker/EMT/commit/f5a8f5ded29802ef48c17d63f9d825077d9f3eaa); versione **1.0**; build **80**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build71_single_topbar.py.

<!-- EMT_RUN:43623259407:ATTEMPT:1 -->
### 2026-11-14T17:50:18Z — CI #210 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43623259407](https://github.com/gulinodesign-maker/EMT/actions/runs/43623259407); avvio 2026-11-14T17:50:18Z UTC; aggiornamento finale 2026-11-14T17:50:55Z UTC; registrazione 2026-11-14T17:51:11+00:00 UTC; evento pull_request.
- **Commit:** [84aee215209f](https://github.com/gulinodesign-maker/EMT/commit/84aee215209f6e78ff069462c608bb52831a79ff); versione **1.0**; build **80**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_telemetry_dock_build62.py.

<!-- EMT_RUN:43623266066:ATTEMPT:1 -->
### 2026-11-14T17:50:22Z — CI #211 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43623266066](https://github.com/gulinodesign-maker/EMT/actions/runs/43623266066); avvio 2026-11-14T17:50:22Z UTC; aggiornamento finale 2026-11-14T17:50:50Z UTC; registrazione 2026-11-14T17:51:01+00:00 UTC; evento pull_request.
- **Commit:** [0014865aa28e](https://github.com/gulinodesign-maker/EMT/commit/0014865aa28ebd69cf0bcdc1836506e1422136ab); versione **1.0**; build **80**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build66_symmetry_ring.py.

<!-- EMT_RUN:43623059437:ATTEMPT:1 -->
### 2026-11-14T17:48:02Z — CI #209 · redesign-hyperrealistic-neon-preview · tentativo 1

- **Esecuzione:** [GitHub Actions 43623059437](https://github.com/gulinodesign-maker/EMT/actions/runs/43623059437); avvio 2026-11-14T17:48:02Z UTC; aggiornamento finale 2026-11-14T17:48:31Z UTC; registrazione 2026-11-14T17:48:41+00:00 UTC; evento pull_request.
- **Commit:** [4b0f61db3889](https://github.com/gulinodesign-maker/EMT/commit/4b0f61db38893fd442454be3d63307ea10eb63f1); versione **1.0**; build **80**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** STATO_PROGETTO.md.

<!-- EMT_RUN:43618637862:ATTEMPT:1 -->
### 2026-11-14T16:59:56Z — CI #208 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43618637862](https://github.com/gulinodesign-maker/EMT/actions/runs/43618637862); avvio 2026-11-14T16:59:56Z UTC; aggiornamento finale 2026-11-14T17:03:21Z UTC; registrazione 2026-11-14T17:03:30+00:00 UTC; evento push.
- **Commit:** [d17b3f658afb](https://github.com/gulinodesign-maker/EMT/commit/d17b3f658afb6c1d4304a050a6a7026e9e304357); versione **1.0**; build **80**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build77_internal_power_dial.py, Tests/verify_build78_unified_scale.py, Tests/verify_build79_power_below_bridge.py, Tests/verify_build80_clean_power_tachometer.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43618349535:ATTEMPT:1 -->
### 2026-11-14T16:56:39Z — CI #207 · build-80-clean-power-ticks-smaller-dial · tentativo 1

- **Esecuzione:** [GitHub Actions 43618349535](https://github.com/gulinodesign-maker/EMT/actions/runs/43618349535); avvio 2026-11-14T16:56:39Z UTC; aggiornamento finale 2026-11-14T16:59:20Z UTC; registrazione 2026-11-14T16:59:28+00:00 UTC; evento pull_request.
- **Commit:** [d2cc4800866b](https://github.com/gulinodesign-maker/EMT/commit/d2cc4800866bb40a4c353a142ff9463d8333417e); versione **1.0**; build **80**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_version.py.

<!-- EMT_RUN:43614497225:ATTEMPT:1 -->
### 2026-11-14T16:14:15Z — CI #206 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43614497225](https://github.com/gulinodesign-maker/EMT/actions/runs/43614497225); avvio 2026-11-14T16:14:15Z UTC; aggiornamento finale 2026-11-14T16:16:40Z UTC; registrazione 2026-11-14T16:16:50+00:00 UTC; evento push.
- **Commit:** [e176cf8b7246](https://github.com/gulinodesign-maker/EMT/commit/e176cf8b72468e07a8729a437ef049b9e77af75d); versione **1.0**; build **79**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build77_internal_power_dial.py, Tests/verify_build78_unified_scale.py, Tests/verify_build79_power_below_bridge.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43614183223:ATTEMPT:1 -->
### 2026-11-14T16:10:52Z — CI #205 · build-79-power-bridge-ratio-speed-reset · tentativo 1

- **Esecuzione:** [GitHub Actions 43614183223](https://github.com/gulinodesign-maker/EMT/actions/runs/43614183223); avvio 2026-11-14T16:10:52Z UTC; aggiornamento finale 2026-11-14T16:13:39Z UTC; registrazione 2026-11-14T16:13:50+00:00 UTC; evento pull_request.
- **Commit:** [4164d66ba28c](https://github.com/gulinodesign-maker/EMT/commit/4164d66ba28c4051e568c48f255adcfcf66584e8); versione **1.0**; build **79**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43603575447:ATTEMPT:1 -->
### 2026-11-14T14:11:37Z — CI #204 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43603575447](https://github.com/gulinodesign-maker/EMT/actions/runs/43603575447); avvio 2026-11-14T14:11:37Z UTC; aggiornamento finale 2026-11-14T14:13:49Z UTC; registrazione 2026-11-14T14:13:58+00:00 UTC; evento push.
- **Commit:** [873467077ec9](https://github.com/gulinodesign-maker/EMT/commit/873467077ec9a55a2b2d5e8d78c6a67922c3eec8); versione **1.0**; build **78**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build77_internal_power_dial.py, Tests/verify_build78_unified_scale.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43603378049:ATTEMPT:1 -->
### 2026-11-14T14:09:26Z — CI #203 · build-78-unified-scale-thin-bridge · tentativo 1

- **Esecuzione:** [GitHub Actions 43603378049](https://github.com/gulinodesign-maker/EMT/actions/runs/43603378049); avvio 2026-11-14T14:09:26Z UTC; aggiornamento finale 2026-11-14T14:11:21Z UTC; registrazione 2026-11-14T14:11:30+00:00 UTC; evento pull_request.
- **Commit:** [92a6ebfceb8b](https://github.com/gulinodesign-maker/EMT/commit/92a6ebfceb8b9b0d0f5f24d1c73920da5a3cd727); versione **1.0**; build **78**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43600345371:ATTEMPT:1 -->
### 2026-11-14T13:33:17Z — CI #202 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43600345371](https://github.com/gulinodesign-maker/EMT/actions/runs/43600345371); avvio 2026-11-14T13:33:17Z UTC; aggiornamento finale 2026-11-14T13:35:34Z UTC; registrazione 2026-11-14T13:35:44+00:00 UTC; evento push.
- **Commit:** [10ea33b8099f](https://github.com/gulinodesign-maker/EMT/commit/10ea33b8099f1e4141d1522dcf2acaf17d67d87e); versione **1.0**; build **77**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_build77_internal_power_dial.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_landscape_geometry.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_map_contour_build48.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43599981897:ATTEMPT:1 -->
### 2026-11-14T13:29:09Z — CI #201 · build-77-integrated-power-dial · tentativo 1

- **Esecuzione:** [GitHub Actions 43599981897](https://github.com/gulinodesign-maker/EMT/actions/runs/43599981897); avvio 2026-11-14T13:29:09Z UTC; aggiornamento finale 2026-11-14T13:32:36Z UTC; registrazione 2026-11-14T13:32:45+00:00 UTC; evento pull_request.
- **Commit:** [cb1f0e730a28](https://github.com/gulinodesign-maker/EMT/commit/cb1f0e730a289009ab2189e2a75eff2e0999a9f7); versione **1.0**; build **77**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_odo_reset_51.py.

<!-- EMT_RUN:43599891934:ATTEMPT:1 -->
### 2026-11-14T13:28:00Z — CI #200 · build-77-integrated-power-dial · tentativo 1

- **Esecuzione:** [GitHub Actions 43599891934](https://github.com/gulinodesign-maker/EMT/actions/runs/43599891934); avvio 2026-11-14T13:28:00Z UTC; aggiornamento finale 2026-11-14T13:28:40Z UTC; registrazione 2026-11-14T13:28:49+00:00 UTC; evento pull_request.
- **Commit:** [6ef7c85af824](https://github.com/gulinodesign-maker/EMT/commit/6ef7c85af824f767872685a4b99d9098d305b1bf); versione **1.0**; build **77**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_map_contour_build48.py.

<!-- EMT_RUN:43599804875:ATTEMPT:1 -->
### 2026-11-14T13:26:54Z — CI #199 · build-77-integrated-power-dial · tentativo 1

- **Esecuzione:** [GitHub Actions 43599804875](https://github.com/gulinodesign-maker/EMT/actions/runs/43599804875); avvio 2026-11-14T13:26:54Z UTC; aggiornamento finale 2026-11-14T13:27:28Z UTC; registrazione 2026-11-14T13:27:36+00:00 UTC; evento pull_request.
- **Commit:** [05295ca35d51](https://github.com/gulinodesign-maker/EMT/commit/05295ca35d51fd8deb856835b0fd3a4da0f08746); versione **1.0**; build **77**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_landscape_geometry.py.

<!-- EMT_RUN:43599708674:ATTEMPT:1 -->
### 2026-11-14T13:25:42Z — CI #198 · build-77-integrated-power-dial · tentativo 1

- **Esecuzione:** [GitHub Actions 43599708674](https://github.com/gulinodesign-maker/EMT/actions/runs/43599708674); avvio 2026-11-14T13:25:42Z UTC; aggiornamento finale 2026-11-14T13:26:08Z UTC; registrazione 2026-11-14T13:26:21+00:00 UTC; evento pull_request.
- **Commit:** [e6e7b9d5a1bb](https://github.com/gulinodesign-maker/EMT/commit/e6e7b9d5a1bb80570a7228d26f8c2f2115d05bbf); versione **1.0**; build **77**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_cockpit.py.

<!-- EMT_RUN:43599600664:ATTEMPT:1 -->
### 2026-11-14T13:24:26Z — CI #197 · build-77-integrated-power-dial · tentativo 1

- **Esecuzione:** [GitHub Actions 43599600664](https://github.com/gulinodesign-maker/EMT/actions/runs/43599600664); avvio 2026-11-14T13:24:26Z UTC; aggiornamento finale 2026-11-14T13:25:00Z UTC; registrazione 2026-11-14T13:25:08+00:00 UTC; evento pull_request.
- **Commit:** [32887f890f1f](https://github.com/gulinodesign-maker/EMT/commit/32887f890f1f9ca06ef47a6d502c2914ac8fb9df); versione **1.0**; build **77**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py.

<!-- EMT_RUN:43448468737:ATTEMPT:1 -->
### 2026-11-13T15:02:00Z — CI #196 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43448468737](https://github.com/gulinodesign-maker/EMT/actions/runs/43448468737); avvio 2026-11-13T15:02:00Z UTC; aggiornamento finale 2026-11-13T15:04:33Z UTC; registrazione 2026-11-13T15:04:45+00:00 UTC; evento push.
- **Commit:** [42e726142115](https://github.com/gulinodesign-maker/EMT/commit/42e72614211580dc771e06f9dc764f33a88fc194); versione **1.0**; build **76**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_build76_bridge_cutoff.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_map_contour_build48.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43447815528:ATTEMPT:1 -->
### 2026-11-13T14:58:06Z — CI #195 · build-76-gps-bridge-clean-cutoff · tentativo 1

- **Esecuzione:** [GitHub Actions 43447815528](https://github.com/gulinodesign-maker/EMT/actions/runs/43447815528); avvio 2026-11-13T14:58:06Z UTC; aggiornamento finale 2026-11-13T15:01:43Z UTC; registrazione 2026-11-13T15:02:03+00:00 UTC; evento pull_request.
- **Commit:** [5326b61e8d5e](https://github.com/gulinodesign-maker/EMT/commit/5326b61e8d5e6a75c5360a5bb992d9e5f3c0ca19); versione **1.0**; build **76**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_cockpit.py.

<!-- EMT_RUN:43447573123:ATTEMPT:1 -->
### 2026-11-13T14:56:35Z — CI #194 · build-76-gps-bridge-clean-cutoff · tentativo 1

- **Esecuzione:** [GitHub Actions 43447573123](https://github.com/gulinodesign-maker/EMT/actions/runs/43447573123); avvio 2026-11-13T14:56:35Z UTC; aggiornamento finale 2026-11-13T14:57:03Z UTC; registrazione 2026-11-13T14:57:14+00:00 UTC; evento pull_request.
- **Commit:** [931b2908532b](https://github.com/gulinodesign-maker/EMT/commit/931b2908532b3a65844814509a70ceedb972040a); versione **1.0**; build **76**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_cockpit.py, Tests/verify_map_contour_build48.py.

<!-- EMT_RUN:43447292257:ATTEMPT:1 -->
### 2026-11-13T14:54:53Z — CI #193 · build-76-gps-bridge-clean-cutoff · tentativo 1

- **Esecuzione:** [GitHub Actions 43447292257](https://github.com/gulinodesign-maker/EMT/actions/runs/43447292257); avvio 2026-11-13T14:54:53Z UTC; aggiornamento finale 2026-11-13T14:55:36Z UTC; registrazione 2026-11-13T14:55:47+00:00 UTC; evento pull_request.
- **Commit:** [705ed2cd5b3b](https://github.com/gulinodesign-maker/EMT/commit/705ed2cd5b3b8c1cd911d5b39b5d07fb01d972c0); versione **1.0**; build **76**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_cockpit.py.

<!-- EMT_RUN:43447132593:ATTEMPT:1 -->
### 2026-11-13T14:53:53Z — CI #192 · build-76-gps-bridge-clean-cutoff · tentativo 1

- **Esecuzione:** [GitHub Actions 43447132593](https://github.com/gulinodesign-maker/EMT/actions/runs/43447132593); avvio 2026-11-13T14:53:53Z UTC; aggiornamento finale 2026-11-13T14:54:20Z UTC; registrazione 2026-11-13T14:54:32+00:00 UTC; evento pull_request.
- **Commit:** [f430f5c173da](https://github.com/gulinodesign-maker/EMT/commit/f430f5c173da2769ee3f903f958fa91be9f07262); versione **1.0**; build **76**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_cockpit.py.

<!-- EMT_RUN:43446905915:ATTEMPT:1 -->
### 2026-11-13T14:52:28Z — CI #191 · build-76-gps-bridge-clean-cutoff · tentativo 1

- **Esecuzione:** [GitHub Actions 43446905915](https://github.com/gulinodesign-maker/EMT/actions/runs/43446905915); avvio 2026-11-13T14:52:28Z UTC; aggiornamento finale 2026-11-13T14:53:06Z UTC; registrazione 2026-11-13T14:53:15+00:00 UTC; evento pull_request.
- **Commit:** [37fec27d24aa](https://github.com/gulinodesign-maker/EMT/commit/37fec27d24aad90e8b64de55872378cab46914d4); versione **1.0**; build **76**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py.

<!-- EMT_RUN:43431278574:ATTEMPT:1 -->
### 2026-11-13T13:09:53Z — CI #190 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43431278574](https://github.com/gulinodesign-maker/EMT/actions/runs/43431278574); avvio 2026-11-13T13:09:53Z UTC; aggiornamento finale 2026-11-13T13:13:03Z UTC; registrazione 2026-11-13T13:13:15+00:00 UTC; evento push.
- **Commit:** [e9b2d4adbb5d](https://github.com/gulinodesign-maker/EMT/commit/e9b2d4adbb5ddfefbcea73a6cb9da71550d2e4ae); versione **1.0**; build **75**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_build75_metal_topbar_speed_shadow.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43430860789:ATTEMPT:1 -->
### 2026-11-13T13:06:59Z — CI #189 · build-75-metal-topbar-speed-shadow · tentativo 1

- **Esecuzione:** [GitHub Actions 43430860789](https://github.com/gulinodesign-maker/EMT/actions/runs/43430860789); avvio 2026-11-13T13:06:59Z UTC; aggiornamento finale 2026-11-13T13:09:36Z UTC; registrazione 2026-11-13T13:09:45+00:00 UTC; evento pull_request.
- **Commit:** [ef91c5346cea](https://github.com/gulinodesign-maker/EMT/commit/ef91c5346cea5803bf18600060da99f5f6ba9b8f); versione **1.0**; build **75**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py.

<!-- EMT_RUN:43420451910:ATTEMPT:1 -->
### 2026-11-13T11:52:01Z — CI #188 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43420451910](https://github.com/gulinodesign-maker/EMT/actions/runs/43420451910); avvio 2026-11-13T11:52:01Z UTC; aggiornamento finale 2026-11-13T11:54:08Z UTC; registrazione 2026-11-13T11:54:20+00:00 UTC; evento push.
- **Commit:** [eb8b92644ec4](https://github.com/gulinodesign-maker/EMT/commit/eb8b92644ec4d4c64bfbc63059fa669ff4f902f9); versione **1.0**; build **74**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/CockpitTabs.swift, Ecojumbo/Views/OtherViews.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43419845447:ATTEMPT:1 -->
### 2026-11-13T11:47:25Z — CI #187 · build-74-speed-phases-neon-testflight · tentativo 1

- **Esecuzione:** [GitHub Actions 43419845447](https://github.com/gulinodesign-maker/EMT/actions/runs/43419845447); avvio 2026-11-13T11:47:25Z UTC; aggiornamento finale 2026-11-13T11:51:15Z UTC; registrazione 2026-11-13T11:51:25+00:00 UTC; evento pull_request.
- **Commit:** [b85d2ba5a609](https://github.com/gulinodesign-maker/EMT/commit/b85d2ba5a60948cb14bcf08a5cb5e24c71f3f454); versione **1.0**; build **74**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build74_speed_phases_neon.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43412198661:ATTEMPT:1 -->
### 2026-11-13T10:50:22Z — CI #186 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43412198661](https://github.com/gulinodesign-maker/EMT/actions/runs/43412198661); avvio 2026-11-13T10:50:22Z UTC; aggiornamento finale 2026-11-13T10:52:28Z UTC; registrazione 2026-11-13T10:52:37+00:00 UTC; evento push.
- **Commit:** [f03fcab59e02](https://github.com/gulinodesign-maker/EMT/commit/f03fcab59e02835c43d41af35a98811dd70d23f1); versione **1.0**; build **73**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/CockpitTabs.swift, Ecojumbo/Views/OtherViews.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_build73_settings_glow_speed.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43411682537:ATTEMPT:1 -->
### 2026-11-13T10:46:30Z — CI #185 · build-73-setup-3x3-led-glow-speed-limits · tentativo 1

- **Esecuzione:** [GitHub Actions 43411682537](https://github.com/gulinodesign-maker/EMT/actions/runs/43411682537); avvio 2026-11-13T10:46:30Z UTC; aggiornamento finale 2026-11-13T10:49:25Z UTC; registrazione 2026-11-13T10:49:38+00:00 UTC; evento pull_request.
- **Commit:** [22234ab055d2](https://github.com/gulinodesign-maker/EMT/commit/22234ab055d269b781a7f8351eaccf2d09f1773a); versione **1.0**; build **73**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_version.py.

<!-- EMT_RUN:43411561824:ATTEMPT:1 -->
### 2026-11-13T10:45:35Z — CI #184 · build-73-setup-3x3-led-glow-speed-limits · tentativo 1

- **Esecuzione:** [GitHub Actions 43411561824](https://github.com/gulinodesign-maker/EMT/actions/runs/43411561824); avvio 2026-11-13T10:45:35Z UTC; aggiornamento finale 2026-11-13T10:46:07Z UTC; registrazione 2026-11-13T10:46:17+00:00 UTC; evento pull_request.
- **Commit:** [57124ae0ccb1](https://github.com/gulinodesign-maker/EMT/commit/57124ae0ccb16f8c2506f01ba3fc2e566fc46d06); versione **1.0**; build **73**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_cockpit.py.

<!-- EMT_RUN:43411419517:ATTEMPT:1 -->
### 2026-11-13T10:44:32Z — CI #183 · build-73-setup-3x3-led-glow-speed-limits · tentativo 1

- **Esecuzione:** [GitHub Actions 43411419517](https://github.com/gulinodesign-maker/EMT/actions/runs/43411419517); avvio 2026-11-13T10:44:32Z UTC; aggiornamento finale 2026-11-13T10:44:56Z UTC; registrazione 2026-11-13T10:45:23+00:00 UTC; evento pull_request.
- **Commit:** [14911b6b68d1](https://github.com/gulinodesign-maker/EMT/commit/14911b6b68d1675d7793bc6ef32945706b0bb551); versione **1.0**; build **73**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build73_settings_glow_speed.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43396081664:ATTEMPT:1 -->
### 2026-11-13T08:48:10Z — CI #182 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43396081664](https://github.com/gulinodesign-maker/EMT/actions/runs/43396081664); avvio 2026-11-13T08:48:10Z UTC; aggiornamento finale 2026-11-13T08:52:54Z UTC; registrazione 2026-11-13T08:53:06+00:00 UTC; evento push.
- **Commit:** [5f187a192309](https://github.com/gulinodesign-maker/EMT/commit/5f187a1923098ca5dda684dbdde16bbbe2ea3990); versione **1.0**; build **72**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_build72_internal_led_contours.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43393862407:ATTEMPT:1 -->
### 2026-11-13T08:31:20Z — CI #181 · build-72-internal-led-contours · tentativo 1

- **Esecuzione:** [GitHub Actions 43393862407](https://github.com/gulinodesign-maker/EMT/actions/runs/43393862407); avvio 2026-11-13T08:31:20Z UTC; aggiornamento finale 2026-11-13T08:33:35Z UTC; registrazione 2026-11-13T08:33:44+00:00 UTC; evento pull_request.
- **Commit:** [d07afa3179e2](https://github.com/gulinodesign-maker/EMT/commit/d07afa3179e2e7c5117e21c1a2a036e76cac7495); versione **1.0**; build **72**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43309759041:ATTEMPT:1 -->
### 2026-11-12T21:23:18Z — CI #180 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43309759041](https://github.com/gulinodesign-maker/EMT/actions/runs/43309759041); avvio 2026-11-12T21:23:18Z UTC; aggiornamento finale 2026-11-12T21:26:10Z UTC; registrazione 2026-11-12T21:26:19+00:00 UTC; evento push.
- **Commit:** [fd6de1e42ebb](https://github.com/gulinodesign-maker/EMT/commit/fd6de1e42ebbeb3b17308baf07586683c843bb93); versione **1.0**; build **71**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build71_single_topbar.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43309262488:ATTEMPT:1 -->
### 2026-11-12T21:20:20Z — CI #179 · build-71-remove-duplicate-gps-top-profile · tentativo 1

- **Esecuzione:** [GitHub Actions 43309262488](https://github.com/gulinodesign-maker/EMT/actions/runs/43309262488); avvio 2026-11-12T21:20:20Z UTC; aggiornamento finale 2026-11-12T21:22:28Z UTC; registrazione 2026-11-12T21:22:39+00:00 UTC; evento pull_request.
- **Commit:** [fa918fccb9e6](https://github.com/gulinodesign-maker/EMT/commit/fa918fccb9e66c052118c7306240cfeccffefed2); versione **1.0**; build **71**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** STATO_PROGETTO.md.

<!-- EMT_RUN:43306056548:ATTEMPT:1 -->
### 2026-11-12T21:01:23Z — CI #178 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43306056548](https://github.com/gulinodesign-maker/EMT/actions/runs/43306056548); avvio 2026-11-12T21:01:23Z UTC; aggiornamento finale 2026-11-12T21:04:03Z UTC; registrazione 2026-11-12T21:04:13+00:00 UTC; evento push.
- **Commit:** [6154b6874067](https://github.com/gulinodesign-maker/EMT/commit/6154b687406710af43b2fd342d7934aecb7c9f89); versione **1.0**; build **70**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/CockpitTabs.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_build70_no_gradients_centered.py, Tests/verify_build_history.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43305481404:ATTEMPT:1 -->
### 2026-11-12T20:57:55Z — CI #177 · build-70-no-colored-gradients-telemetry-tangent · tentativo 1

- **Esecuzione:** [GitHub Actions 43305481404](https://github.com/gulinodesign-maker/EMT/actions/runs/43305481404); avvio 2026-11-12T20:57:55Z UTC; aggiornamento finale 2026-11-12T21:00:49Z UTC; registrazione 2026-11-12T21:01:00+00:00 UTC; evento pull_request.
- **Commit:** [1cc8f6b8c797](https://github.com/gulinodesign-maker/EMT/commit/1cc8f6b8c79778f17e93f99b63075db106f103a3); versione **1.0**; build **70**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** STATO_PROGETTO.md, Tests/verify_build_history.py.

<!-- EMT_RUN:43305267533:ATTEMPT:1 -->
### 2026-11-12T20:56:35Z — CI #176 · build-70-no-colored-gradients-telemetry-tangent · tentativo 1

- **Esecuzione:** [GitHub Actions 43305267533](https://github.com/gulinodesign-maker/EMT/actions/runs/43305267533); avvio 2026-11-12T20:56:35Z UTC; aggiornamento finale 2026-11-12T20:56:57Z UTC; registrazione 2026-11-12T20:57:07+00:00 UTC; evento pull_request.
- **Commit:** [bba0229a0634](https://github.com/gulinodesign-maker/EMT/commit/bba0229a063426ffb8b82f1fca7afaf955f93879); versione **1.0**; build **70**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43293155559:ATTEMPT:1 -->
### 2026-11-12T19:43:56Z — CI #175 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43293155559](https://github.com/gulinodesign-maker/EMT/actions/runs/43293155559); avvio 2026-11-12T19:43:56Z UTC; aggiornamento finale 2026-11-12T19:49:21Z UTC; registrazione 2026-11-12T19:49:34+00:00 UTC; evento push.
- **Commit:** [bb7a05b0a399](https://github.com/gulinodesign-maker/EMT/commit/bb7a05b0a39974456f45abb4f5ac4f4491fd5ca0); versione **1.0**; build **69**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/CockpitTabs.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_build69_filled_areas_profile.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43292716756:ATTEMPT:1 -->
### 2026-11-12T19:41:21Z — CI #174 · build-69-area-gradients-double-profile · tentativo 1

- **Esecuzione:** [GitHub Actions 43292716756](https://github.com/gulinodesign-maker/EMT/actions/runs/43292716756); avvio 2026-11-12T19:41:21Z UTC; aggiornamento finale 2026-11-12T19:43:09Z UTC; registrazione 2026-11-12T19:43:20+00:00 UTC; evento pull_request.
- **Commit:** [f41863ba0994](https://github.com/gulinodesign-maker/EMT/commit/f41863ba099476941eb7239d33316fff5850e4f7); versione **1.0**; build **69**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py.

<!-- EMT_RUN:43282616860:ATTEMPT:1 -->
### 2026-11-12T18:42:24Z — CI #173 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43282616860](https://github.com/gulinodesign-maker/EMT/actions/runs/43282616860); avvio 2026-11-12T18:42:24Z UTC; aggiornamento finale 2026-11-12T18:45:46Z UTC; registrazione 2026-11-12T18:45:58+00:00 UTC; evento push.
- **Commit:** [7552aeb50d88](https://github.com/gulinodesign-maker/EMT/commit/7552aeb50d88d2a0525002824d938f2bf153791b); versione **1.0**; build **68**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Ecojumbo.xcodeproj/project.pbxproj, Ecojumbo/Views/CockpitComponents.swift, Ecojumbo/Views/CockpitTabs.swift, Ecojumbo/Views/EcojumboRootView.swift, STATO_PROGETTO.md, Tests/verify_build60_setup_navigation.py, Tests/verify_build61_setup_grid.py, Tests/verify_build65_ui.py, Tests/verify_build66_symmetry_ring.py, Tests/verify_build67_user_fixes.py, Tests/verify_build68_gradient_layout.py, Tests/verify_cockpit.py, Tests/verify_custom_themes_build63.py, Tests/verify_custom_themes_build64.py, Tests/verify_map_alignment_odo_keyboard52.py, Tests/verify_menu_orientation_build58.py, Tests/verify_minimal_navigation_build59.py, Tests/verify_odo_reset_51.py, Tests/verify_secondary_telemetry50.py, Tests/verify_speed_font_build53.py, Tests/verify_system_clock_build54.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43282152539:ATTEMPT:1 -->
### 2026-11-12T18:39:42Z — CI #172 · build-68-shared-gradient-centered-telemetry · tentativo 1

- **Esecuzione:** [GitHub Actions 43282152539](https://github.com/gulinodesign-maker/EMT/actions/runs/43282152539); avvio 2026-11-12T18:39:42Z UTC; aggiornamento finale 2026-11-12T18:41:59Z UTC; registrazione 2026-11-12T18:42:15+00:00 UTC; evento pull_request.
- **Commit:** [c4472ed4064f](https://github.com/gulinodesign-maker/EMT/commit/c4472ed4064ff4d3a1eaba12fd1c99daa2d01c5a); versione **1.0**; build **68**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** Tests/verify_build68_gradient_layout.py.

<!-- EMT_RUN:43281981908:ATTEMPT:1 -->
### 2026-11-12T18:38:42Z — CI #171 · build-68-shared-gradient-centered-telemetry · tentativo 1

- **Esecuzione:** [GitHub Actions 43281981908](https://github.com/gulinodesign-maker/EMT/actions/runs/43281981908); avvio 2026-11-12T18:38:42Z UTC; aggiornamento finale 2026-11-12T18:39:10Z UTC; registrazione 2026-11-12T18:39:20+00:00 UTC; evento pull_request.
- **Commit:** [7fbc540d913f](https://github.com/gulinodesign-maker/EMT/commit/7fbc540d913f73ab0fba79647ad8b53652142a0a); versione **1.0**; build **68**.
- **Esito workflow:** **FAILURE**.
- **Test automatici:** Controlli strutturali Python: **FAILURE**; Test protocollo JK Bluetooth (sola lettura): **NON ESEGUITO**; Test barre dinamiche: **NON ESEGUITO**.
- **Compilazione simulatore:** **NON ESEGUITO**.
- **Errori rilevati:** Controlli strutturali Python. Dettagli nei log GitHub.
- **File modificati nel commit:** Tests/verify_build68_gradient_layout.py, Tests/verify_telemetry_dock_build62.py, Tests/verify_version.py.

<!-- EMT_RUN:43276540175:ATTEMPT:1 -->
### 2026-11-12T18:07:27Z — CI #170 · main · tentativo 1

- **Esecuzione:** [GitHub Actions 43276540175](https://github.com/gulinodesign-maker/EMT/actions/runs/43276540175); avvio 2026-11-12T18:07:27Z UTC; aggiornamento finale 2026-11-12T18:09:21Z UTC; registrazione 2026-11-12T18:09:34+00:00 UTC; evento push.
- **Commit:** [1e306497498e](https://github.com/gulinodesign-maker/EMT/commit/1e306497498e838715aac03dac3cb12a2c6637f5); versione **1.0**; build **67**.
- **Esito workflow:** **SUCCESS**.
- **Test automatici:** Controlli strutturali Python: **RIUSCITO**; Test protocollo JK Bluetooth (sola lettura): **RIUSCITO**; Test barre dinamiche: **RIUSCITO**.
- **Compilazione simulatore:** **RIUSCITO**.
- **Errori rilevati:** Nessun passaggio fallito riportato dall'API GitHub.
- **File modificati nel commit:** .github/scripts/record_build_history.py, .github/workflows/ios-build.yml, .github/workflows/record-build-history.yml, AGENTS.md, BUILD_HISTORY.md, STATO_PROGETTO.md, Tests/verify_build_history.py, docs/ISTRUZIONI_PROGETTO_CHATGPT.md.
<!-- BUILD_HISTORY_AUTO_END -->

## Evidenze storiche preesistenti (ricostruzione manuale il 12/11/2026)

Queste voci precedono l'attivazione della registrazione automatica; riportano solo gli esiti verificati via API GitHub. Le liste complete dei file si consultano tramite i rispettivi commit.

| Build/contesto | Commit | Esecuzione CI | Test Python / JK / barre | Compilazione simulator | Esito |
| --- | --- | --- | --- | --- | --- |
| 1.0 (67), main | [b48ce3b](https://github.com/gulinodesign-maker/EMT/commit/b48ce3b493923e8e4d785d654fe8a7dcd18c5751) | [43267365428](https://github.com/gulinodesign-maker/EMT/actions/runs/43267365428), 12/11 17:14 UTC | riusciti / riusciti / riusciti | riuscita | successo |
| 1.0 (67), PR #53 | [623459b](https://github.com/gulinodesign-maker/EMT/commit/623459b987768e49eca1f9f6d2fc5f91e1c89562) | [43266614829](https://github.com/gulinodesign-maker/EMT/actions/runs/43266614829), 12/11 17:10 UTC | riusciti / riusciti / riusciti | riuscita | successo |
| 1.0 (66), main | [2082057](https://github.com/gulinodesign-maker/EMT/commit/2082057a00414ecd201f8e5a4fae271cfdc8b17d) | [43254110364](https://github.com/gulinodesign-maker/EMT/actions/runs/43254110364), 12/11 16:01 UTC | riusciti / riusciti / riusciti | riuscita | successo |
| sviluppo build 65 | [f0f6aa4](https://github.com/gulinodesign-maker/EMT/commit/f0f6aa448adb96a6b83601087c1e6a3a2e0eb13e) | [43237377970](https://github.com/gulinodesign-maker/EMT/actions/runs/43237377970), 12/11 14:27 UTC | falliti / saltati / saltati | saltata | errore |

Nota: gli upload TestFlight sono **separati** dalla CI. [Build 67: upload Apple riuscito](https://github.com/gulinodesign-maker/EMT/actions/runs/43267365446); [build 66: upload Apple riuscito](https://github.com/gulinodesign-maker/EMT/actions/runs/43254110459). Questo NON certifica distribuzione ai tester.
