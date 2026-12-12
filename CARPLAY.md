# EMT CarPlay — prima integrazione sperimentale

Categoria candidata: Driving Task (approvazione Apple richiesta). Non è mirroring del cockpit. Interfaccia nativa CarPlay con stato batteria e collegamento, dati scaduti nascosti. I manager Bluetooth/CAN sono condivisi con l'iPhone; non viene avviata una nuova autenticazione CAN dalla scena CarPlay. Nessuna modifica alle impostazioni della centralina.

La configurazione e lo schema condiviso Ecojumbo-CarPlay sono separati dallo schema Ecojumbo ordinario. La configurazione ordinaria non richiede entitlement aggiuntivi. Prima di archiviare Ecojumbo-CarPlay, verificare l'approvazione dell'entitlement com.apple.developer.carplay-driving-task per it.ecojumbo.battery, profilo di distribuzione e numero build effettivamente libero su App Store Connect. Non riutilizzare 153/154; configurare la numerazione Xcode Cloud prima di distribuire.

Workflow Xcode Cloud: selezionare schema Ecojumbo-CarPlay, branch feature/carplay-emt, azione Archive iOS e distribuzione TestFlight interna. Verificare log, firma e presenza della build elaborata. Non attivare il workflow di pubblicazione GitHub Actions.

Test necessari: compilazione SDK iOS reale, avvio SwiftUI iPhone, connessione/disconnessione CarPlay, schermo bloccato, BMS e CAN, perdita dati e valori scaduti, riattivazione iPhone. La modalità bluetooth-central non garantisce polling CAN continuo in background; non considerare il display sostitutivo del tachimetro omologato. Non ancora compilato o verificato su dispositivo.

Riferimento Apple: https://developer.apple.com/documentation/carplay/preparing-your-ios-app-for-carplay-development

## Preparazione build 157
Il 13 dicembre 2026 l'utente ha mostrato la conferma Apple del diritto CarPlay Driving Task App e la spunta attiva sul Bundle ID it.ecojumbo.battery. Sul solo branch feature/carplay-emt anche lo schema ordinario Ecojumbo usa CarPlay per Archive, così un workflow Xcode Cloud esistente che archivia Ecojumbo non esclude il permesso. Debug e il branch main restano invariati. CURRENT_PROJECT_VERSION impostato a 157 come candidato successivo alla 156 installata dall'utente; confermare disponibilità e numero successivo Xcode Cloud in App Store Connect. Non ancora archiviato, firmato né testato.

## Candidato 158
La 157 è stata aperta sul display reale dall'utente. Il nuovo layout offre quattro pagine CarPlay native: Cockpit, Batteria, Viaggio, Connessione. Tab bar se supportata, griglia altrimenti. Aggiornamento ogni 2 s, dati CAN scaduti nascosti anche in caso di sospensione del polling. Nessun comando di scrittura o configurazione avanzata aggiunto. Mappa interattiva, grafica SwiftUI, temi e impostazioni dettagliate non fanno parte del supporto Driving Task. Il cockpit iPhone resta invariato; il funzionamento reale di BLE/CAN e la compilazione della 158 non sono ancora verificati. Numero candidato; Xcode Cloud assegna il numero effettivo.
