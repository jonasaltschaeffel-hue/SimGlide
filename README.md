# SimGlide – Flugbuch für Condor-IGC-Dateien

Eine Web-App für Segelflüge aus dem Condor Soaring Simulator. Ohne Einrichtung läuft sie komplett im Browser (Flüge in der IndexedDB). Mit der Online-Funktion (Supabase) gibt es Konten, online gespeicherte Flüge und Gefährten.

## Starten
- `index.html` doppelklicken (öffnet sich im Browser), oder
- GitHub Pages für dieses Repo aktivieren (Settings → Pages → Branch `main`, Ordner `/`).

## Funktionen
- **Upload**: IGC-Dateien aus Condor hineinziehen oder auswählen (mehrere gleichzeitig). Condor legt sie unter `Dokumente\Condor3\FlightTracks` (bzw. `Condor2`) ab.
- **Flugbuch**: Karten mit Spur-Vorschau, Punkten, Strecke und Geschwindigkeit; Suche und Sortierung.
- **Flugansicht**: Karte (Topo/Straße/Satellit), Spur nach Steigen/Sinken oder Höhe eingefärbt, Thermikmarker, Wertungsstrecke, Condor-Aufgabe.
- **Barogramm**: Höhe, Vario oder Geschwindigkeit; Fadenkreuz mit Werten; Klick setzt den Segler auf die Karte; Ziehen markiert einen Abschnitt und zeigt dessen Werte (Dauer, Höhendifferenz, Ø Vario, Strecke, Geschwindigkeit, Gleitzahl).
- **Wiedergabe** mit 10- bis 300-facher Geschwindigkeit (Leertaste: Start/Pause, Pfeiltasten: springen).
- **Analyse**: Flugzeit, Max-Höhe, Kreisanteil, Ø Steigen, Steigwert-Verteilung, Thermikliste, Gleitflüge mit Gleitzahl, Kreisrichtung.
- **Wertung** (eigene, angelehnt an Online-Wettbewerbe): Freie Strecke (bis 5 Schenkel), flaches Dreieck (×1,2) und FAI-Dreieck (×1,3), geteilt durch den Flugzeugindex (Richtwerte, pro Flug anpassbar).
- **Aufgabe**: Die in der IGC-Datei deklarierte Condor-Aufgabe (C-Datensätze) wird angezeigt und vereinfacht mit Zylindern geprüft (Abflug, Wendepunkte, Ankunft, Aufgabengeschwindigkeit).
- **Statistik**: Summen, Strecke pro Monat, Bestenliste, Rangliste nach Pilot und Flugzeug.
- **Konten** (mit Online-Funktion): registrieren, anmelden, Passwort zurücksetzen, Anzeigename ändern.
- **Online-Flüge**: Hochgeladene Flüge liegen im Konto, mit Sichtbarkeit *Öffentlich*, *Nur Gefährten* oder *Privat* (pro Flug änderbar). Flüge, die vorher nur im Browser lagen, lassen sich ins Konto übertragen.
- **Entdecken**: die neuesten öffentlichen Flüge aller Piloten, auch ohne Anmeldung.
- **Gefährten**: Piloten suchen, Anfrage senden, annehmen oder ablehnen; eigene Seite mit den Flügen deiner Gefährten; Pilotenprofile mit Statistik.

## Online-Funktion einrichten (einmalig, ca. 10 Minuten)

1. Auf https://supabase.com kostenlos registrieren und ein **neues Projekt** anlegen (Region z. B. Frankfurt). Das Datenbank-Passwort gut aufheben.
2. Im Projekt links **SQL Editor** öffnen, den kompletten Inhalt von [`supabase/schema.sql`](supabase/schema.sql) einfügen und **Run** klicken. Das legt Tabellen und Zugriffsregeln an.
3. **Authentication → URL Configuration**: als *Site URL* die Adresse der App eintragen, z. B. `https://jonasaltschaeffel-hue.github.io/SimGlide/`, und dieselbe Adresse unter *Redirect URLs* hinzufügen. Sonst führen die Links in Bestätigungs- und Passwort-Mails ins Leere.
4. **Authentication → Sign In / Providers → Email**: Ist *Confirm email* an, muss jeder neue Pilot seine E-Mail bestätigen. Der eingebaute Mailversand von Supabase schafft nur wenige Mails pro Stunde. Für den Anfang ist es am einfachsten, *Confirm email* auszuschalten.
5. **Project Settings → API** (bzw. *Data API* / *API Keys*): die *Project URL* und den öffentlichen **anon**- bzw. **publishable**-Schlüssel kopieren und in [`config.js`](config.js) eintragen. Niemals den *service_role*- bzw. *secret*-Schlüssel verwenden.
6. `config.js` committen. Sobald GitHub Pages neu gebaut hat, erscheinen in der App *Entdecken*, *Gefährten* und *Anmelden*.

Der anon-/publishable-Schlüssel darf öffentlich im Repo stehen: Was jeder sehen und ändern darf, regeln die Zugriffsregeln in `schema.sql` (Row Level Security). Private Flüge sieht nur der Besitzer, „Nur Gefährten“-Flüge nur bestätigte Gefährten.
