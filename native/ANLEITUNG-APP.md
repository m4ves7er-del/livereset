# Neustart 66 als echte iPhone-App installieren

Die App wird automatisch von GitHub gebaut. Du installierst sie mit dem kostenlosen Programm **Sideloadly** von deinem Windows-PC aus und meldest dich dabei mit deiner Apple-ID an. Ein Apple-Entwicklerkonto brauchst du nicht.

## Einmalig vorbereiten (Windows-PC)

1. **iTunes und iCloud von Apples Webseite installieren**, nicht aus dem Microsoft Store:
   - iTunes: https://www.apple.com/de/itunes/ → „Andere Versionen“ → Windows 64 Bit
   - iCloud für Windows: über https://support.apple.com/de-de/103232

   Sideloadly braucht die Versionen von der Webseite. Wenn du die Store-Versionen schon hast, deinstalliere sie vorher.
2. **Sideloadly herunterladen und installieren:** https://sideloadly.io → Download für Windows.

## Die App herunterladen

Lade die Datei **Neustart66.ipa** von hier herunter:

https://github.com/m4ves7er-del/livereset/releases/tag/iphone-app

Die Datei wird bei jeder Änderung an der App automatisch neu gebaut.

## Auf das iPhone bringen

1. Schließ das iPhone per Kabel an den PC an. Entsperr es und tippe auf **„Vertrauen“**.
2. Öffne Sideloadly. Oben links sollte dein iPhone erscheinen.
3. Zieh die Datei `Neustart66.ipa` in das Sideloadly-Fenster.
4. Gib bei „Apple ID“ deine Apple-ID ein und klicke auf **Start**. Danach fragt Sideloadly nach deinem Passwort und gegebenenfalls nach dem Bestätigungscode.
5. Warte, bis unten **„Done“** steht.

## Auf dem iPhone freischalten (nur beim ersten Mal)

1. **Entwicklermodus:** Einstellungen → Datenschutz & Sicherheit → ganz unten **Entwicklermodus** → einschalten. Das iPhone startet dann neu. Nach dem Neustart bestätigst du mit „Einschalten“.
2. **Deiner Apple-ID vertrauen:** Einstellungen → Allgemein → **VPN & Geräteverwaltung** → deine Apple-ID antippen → **Vertrauen**.
3. Öffne jetzt **Neustart 66** vom Home-Bildschirm.

## In der App einrichten

- **Apple Health:** Tools → „Mit Apple Health verbinden“ → alles erlauben. Ab dann werden Schritte, Trainingsminuten, Schlaf und Achtsamkeitsminuten bei jedem Öffnen übernommen. Garmin-Daten kommen mit, wenn Garmin Connect mit Health verbunden ist (Garmin Connect → Mehr → Einstellungen → Verbundene Apps → Apple Health).
- **Wenn Apple Health nicht verbindet:** Mit einer kostenlosen Apple-ID nimmt Sideloadly die Health-Berechtigung oft nicht mit. Die App zeigt dann „Missing com.apple.developer.healthkit entitlement“. Nimm in dem Fall „Plan B: Werte per Kurzbefehl holen“ unter Tools → Apple Health. Dort steht Schritt für Schritt, wie du den Kurzbefehl „Neustart Health“ anlegst. Danach holt ein Tipp in der App Schritte und Trainingsminuten aus Health.
- **Erinnerungen:** Profil → Erinnerungen → „Erinnerungen einschalten“. Dazu gehört auch die Zahl am App-Symbol.
- **Deinen bisherigen Stand mitnehmen:**
  1. In der Web-App (Home-Bildschirm-Version) unter Profil auf **„Sicherung kopieren“** tippen.
  2. In der neuen App unter Profil auf **„Sicherung einfügen“** tippen, den Text einfügen und auf **„Wiederherstellen“** tippen.

## Alle 7 Tage erneuern

Mit einer kostenlosen Apple-ID läuft die App nach 7 Tagen ab. Danach startet sie nicht mehr, deine Daten bleiben aber erhalten. So erneuerst du sie:

- **Von Hand:** iPhone anschließen, in Sideloadly dieselbe IPA-Datei laden und auf **Start** klicken. Das dauert etwa eine Minute.
- **Automatisch:** In Sideloadly gibt es die Option, Apps automatisch über WLAN zu erneuern, solange PC und iPhone im selben Netz sind. Den Schalter findest du in Sideloadly unter den erweiterten Optionen.

## Updates

Wenn es eine neue Version gibt, lädst du die neue `Neustart66.ipa` herunter und installierst sie genauso über Sideloadly. Die App wird überschrieben, deine Daten bleiben.

## Wenn etwas nicht klappt

- **„Unable to verify app“ oder die App startet nicht:** Prüfe, ob du unter VPN & Geräteverwaltung vertraut hast und ob der Entwicklermodus an ist.
- **Apple Health verbindet sich nicht:** Schick Claude einen Screenshot der Fehlermeldung.
- **Sideloadly meldet einen Fehler mit der Apple-ID:** Melde dich einmal unter https://appleid.apple.com an und prüfe, ob dort alles bestätigt ist. Danach erneut versuchen.
