# SimGlide – Flugbuch für Condor-IGC-Dateien

Eine Web-App für Segelflüge aus dem Condor Soaring Simulator. Ohne Einrichtung läuft sie komplett im Browser (Flüge in der IndexedDB). Mit der Online-Funktion (Firebase) gibt es Konten, online gespeicherte Flüge und Freunde.

## Starten
- `index.html` doppelklicken (öffnet sich im Browser), oder
- GitHub Pages für dieses Repo aktivieren (Settings → Pages → Branch `main`, Ordner `/`).

## Funktionen
- **Upload**: IGC-Dateien aus Condor hineinziehen oder auswählen (mehrere gleichzeitig). Condor legt sie unter `Dokumente\Condor3\FlightTracks` (bzw. `Condor2`) ab.
- **Flugbuch**: Karten mit Spur-Vorschau auf Topokarte, Punkten, Strecke und Geschwindigkeit; Suche und Sortierung.
- **Flugansicht**: Karte (Topo/Straße/Satellit), Spur nach Steigen/Sinken oder Höhe eingefärbt, Thermikmarker, Wertungsstrecke, Condor-Aufgabe.
- **Barogramm**: Höhe, Vario oder Geschwindigkeit; Fadenkreuz mit Werten; Klick setzt den Segler auf die Karte; Ziehen markiert einen Abschnitt und zeigt dessen Werte (Dauer, Höhendifferenz, Ø Vario, Strecke, Geschwindigkeit, Gleitzahl).
- **Wiedergabe** mit 10- bis 300-facher Geschwindigkeit (Leertaste: Start/Pause, Pfeiltasten: springen).
- **Analyse**: Flugzeit, Max-Höhe, Kreisanteil, Ø Steigen, Steigwert-Verteilung, Thermikliste, Gleitflüge mit Gleitzahl, Kreisrichtung.
- **Wertung** (eigene, angelehnt an Online-Wettbewerbe): Freie Strecke (bis 5 Schenkel), flaches Dreieck (×1,2) und FAI-Dreieck (×1,3), geteilt durch den Flugzeugindex nach der [DAeC-Indexliste Wettbewerbe 2026](https://www.daec.de/media/files/Dateien/Sportarten/Segelflug/Downloads/DAeC_Indexliste_Wettbewerbe_2026.pdf), Tabelle „Klassenübergreifend“. Nur ein Admin kann den Index eines Flugs festlegen. Ältere Flüge mit automatisch vergebenem Index werden beim Laden umgestellt.
- **Aufgabe**: Die in der IGC-Datei deklarierte Condor-Aufgabe (C-Datensätze) wird angezeigt und vereinfacht mit Zylindern geprüft (Abflug, Wendepunkte, Ankunft, Aufgabengeschwindigkeit).
- **Start- und Landeplatz**: aus den Flugplätzen der Condor-Aufgabe (sonst Entfernung und Richtung zum nächsten Platz, z. B. „Außenlandung 5 km O Noetsch“), dazu die Condor-Landschaft.
- **Start und Motor**: erkennt die Startart (Motorlauf beim Start = Eigenstart, Steigen über 8 m/s = Windenstart, sonst F-Schlepp; Luftstart, wenn die Aufzeichnung in der Luft beginnt) (Schleppzeit, Ausklinkhöhe) sowie Motorläufe aus ENL/MOP/RPM der IGC-Datei. Karte und Barogramm markieren sie; gewertet wird der längste Abschnitt ohne Motor. Die Startart steht im Flugkopf und auf den Flugkarten.
- **Fotos**: bis zu 12 Fotos pro Flug (im Browser verkleinert, ohne GPS-/EXIF-Daten, in Firestore gespeichert), Vollbildansicht, Titelbild auf den Flugkarten. Sichtbar für alle, die den Flug sehen dürfen.
- **Flugdatum**: standardmäßig der Tag des Hochladens, bei eigenen Flügen in der Übersicht änderbar.
- **Rangliste**: Piloten-Wertung (Summe der 6 besten Flüge) und beste Einzelflüge, indexkorrigiert; Zeitraum Saison, Monat oder gesamt.
- **Statistik**: Summen, Strecke pro Monat, Bestenliste, Rangliste nach Pilot und Flugzeug.
- **Konten** (mit Online-Funktion): registrieren, anmelden, Passwort zurücksetzen (per E-Mail-Link) oder angemeldet ändern, Anzeigename ändern.
- **Online-Flüge**: Hochgeladene Flüge liegen im Konto, mit Sichtbarkeit *Öffentlich*, *Nur Freunde* oder *Privat* (pro Flug änderbar). Flüge, die vorher nur im Browser lagen, lassen sich ins Konto übertragen.
- **Entdecken**: die neuesten öffentlichen Flüge aller Piloten, auch ohne Anmeldung.
- **Vergleich**: Jeder Flug wird automatisch mit anderen Flügen abgeglichen, die am selben Tag hochgeladen wurden, die sich mindestens 5 Minuten überschneiden und in derselben Gegend stattfanden (z. B. dieselbe Condor-Mehrspieler-Session). Bis zu 5 davon lassen sich einblenden: Spur auf der Karte, Höhe im Barogramm, mitfliegende Segler bei der Wiedergabe. Zusätzlich lässt sich jeder beliebige Flug von Hand dazulegen, nach Uhrzeit oder mit ausgerichteten Startzeiten.
- **Freunde**: Piloten suchen, Anfrage senden, annehmen oder ablehnen; eigene Seite mit den Flügen deiner Freunde; Pilotenprofile mit Statistik.

## Online-Funktion einrichten (Firebase, einmalig ca. 10 Minuten)

Der kostenlose Firebase-Tarif („Spark“) reicht völlig aus. Eine Kreditkarte ist nicht nötig.

1. **Projekt anlegen:** https://console.firebase.google.com öffnen, **Projekt hinzufügen**, Namen vergeben (z. B. `simglide`). Google Analytics wird nicht gebraucht.
2. **Anmeldung aktivieren:** links **Build → Authentication → Jetzt starten**, unter *Anmeldemethode* **E-Mail-Adresse/Passwort** aktivieren und speichern.
3. **Domain erlauben:** **Authentication → Einstellungen → Autorisierte Domains → Domain hinzufügen:** `jonasaltschaeffel-hue.github.io`
4. **Datenbank anlegen:** **Build → Firestore Database → Datenbank erstellen**, Standort in Europa wählen (z. B. `eur3` oder `europe-west3` Frankfurt), **im Produktionsmodus starten**.
5. **Regeln:** in Firestore den Reiter **Regeln** öffnen, alles löschen, den kompletten Inhalt von [`firestore.rules`](firestore.rules) einfügen und **Veröffentlichen**.
6. **Indexe:** im Reiter **Indexe → Zusammengesetzt → Index hinzufügen** diese drei anlegen (Sammlung jeweils `flights`, Abfragebereich *Sammlung*):

   | Feld 1 | Feld 2 | Feld 3 |
   |---|---|---|
   | `visibility` aufsteigend | `created_at` absteigend | |
   | `user_id` aufsteigend | `created_at` absteigend | |
   | `user_id` aufsteigend | `visibility` aufsteigend | `created_at` absteigend |

   Wird einer vergessen, zeigt die App an der Stelle einen Link „Index jetzt in Firebase anlegen“.
7. **Web-App registrieren:** Zahnrad → **Projekteinstellungen → Allgemein → Meine Apps → Web (`</>`)**, Spitznamen vergeben, *Firebase Hosting* nicht ankreuzen, **App registrieren**. Das angezeigte Objekt `firebaseConfig` in [`config.js`](config.js) bei `firebase:` einsetzen und committen.

Nach ein bis zwei Minuten (GitHub Pages) erscheinen in der App *Entdecken*, *Freunde* und *Anmelden*.

Die Werte in `config.js` sind öffentlich und dürfen im Repo stehen. Was jeder lesen und schreiben darf, regelt [`firestore.rules`](firestore.rules): Private Flüge sieht nur der Besitzer, „Nur Freunde“-Flüge nur bestätigte Freunde, und niemand kann fremde Flüge ändern oder löschen.

Wer die Firebase-Kommandozeile nutzt, kann Schritte 5 und 6 auch mit `firebase deploy --only firestore` erledigen (`firebase.json` und `firestore.indexes.json` liegen bei).

### Passwort-zurücksetzen-Link auf SimGlide umleiten
Damit der Link in der E-Mail direkt in SimGlide ein neues Passwort setzt: Firebase-Konsole → **Authentication → Templates → Password reset** → Stift → **Customize action URL** → `https://jonasaltschaeffel-hue.github.io/SimGlide/` eintragen und speichern. Dort lässt sich auch die Sprache auf Deutsch stellen.

### Admin
Konten, deren Firebase-UID in `firestore.rules` in der Funktion `isAdmin()` steht, dürfen alle Flüge sehen und löschen. Ihre UID muss zusätzlich in `index.html` bei `ADMINS` stehen, damit die App die Knöpfe zeigt. Man findet die UID in der Firebase-Konsole unter Authentication → Users.
- Auf jeder Flugseite gibt es dann „Flug löschen (Admin)“ und im Reiter Wertung „Index festlegen (Admin)“.
- Der Menüpunkt **Admin** listet alle Piloten (auch Flüge ohne Profil) mit Anzahl der Flüge, Suche und Knopf „Löschen“.
- Auf jedem Pilotenprofil gibt es „Pilot und alle Daten löschen“. Das entfernt alle Flüge (auch private), das Profil, den Benutzernamen, Freundschaften und Anfragen. Das Anmeldekonto selbst löscht man in der Firebase-Konsole unter Authentication.

Nach jeder Änderung an `firestore.rules` die Datei in der Firebase-Konsole unter Firestore Database → Regeln komplett einfügen und „Veröffentlichen“.

### Speicherung

- Konten: Firebase Authentication (E-Mail und Passwort)
- Profile, Flüge, Freunde: Firestore. Die IGC-Datei wird komprimiert in Teilen unter `flights/{id}/chunks` abgelegt, die Kennzahlen für Listen direkt im Flugdokument.
