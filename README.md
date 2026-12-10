# SimGlide – Flugbuch für Condor-IGC-Dateien

Eine Web-App in einer einzigen Datei (`index.html`). Sie läuft komplett im Browser, ohne Server: Die Flüge werden in der IndexedDB des Browsers gespeichert.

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
