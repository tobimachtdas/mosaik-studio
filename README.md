<p align="center">
  <img src="launcher/icon.png" width="96" alt="Mosaik Studio">
</p>

<h1 align="center">Mosaik Studio</h1>

<p align="center">
  Fotobuch-Seiten lückenlos aus deinen Fotos setzen: weniger Seiten, weniger Kosten.<br>
  Kostenlos, ohne Anmeldung, läuft komplett auf deinem Rechner.
</p>

<p align="center">
  <a href="https://github.com/tobimachtdas/mosaik-studio/releases/latest"><b>Download für Windows und Mac</b></a> ·
  <a href="https://www.youtube.com/@tobimachtdas">YouTube: Tobimachtdas</a>
</p>

---

![Mosaik Studio mit drei Fotobuchseiten und 30 künstlichen Landschaftsmotiven](docs/screenshots/mosaik-studio-vorschau.png)

*Echter Screenshot der laufenden App mit eigens gezeichneten, unpersönlichen Beispielmotiven. Keine privaten Fotos.*

## Warum Mosaik Studio

Fotobücher werden pro Seite bezahlt. Die automatischen Layouts vieler Anbieter lassen großzügige Ränder und Abstände und setzen nur wenige Fotos auf eine Seite. Bei vielen Bildern braucht das Buch dadurch schnell doppelt so viele Seiten.

Mosaik Studio setzt deine Fotos dagegen als lückenloses Mosaik: Jede Seite wird bis an den Rand gefüllt, die Bilder behalten ihr Seitenverhältnis und bleiben chronologisch sortiert.

**Praxisbeispiel:** 366 Urlaubsfotos passten auf rund 33 Seiten. Das fertige Fotobuch kostete etwa 60 bis 70 € statt der über 150 €, die mit den automatischen Layouts des Anbieters angefallen wären. Wie viel du sparst, hängt von Anbieter, Format und aktuellen Preisen ab.

## So funktioniert es

1. **Fotos laden:** Ordner wählen oder Bilder ins Fenster ziehen. Die Sortierung nach Aufnahmedatum geschieht automatisch.
2. **Seite einrichten:** Fotobuchformat, Layout, Beschnitt und Abstände wählen. Die Vorschau zeigt sofort alle Seiten.
3. **Feinschliff:** Bilder per Ziehen tauschen, drehen, ausblenden oder den Ausschnitt verschieben.
4. **Exportieren:** Alle Seiten als ZIP mit JPG-Dateien (oder als PDF) speichern.
5. **Beim Fotobuchanbieter:** Für jede Seite das Layout mit **einem einzigen Foto über die ganze Seite** (oft „randlos“ oder „vollflächig“) wählen und die exportierten Seiten der Reihe nach einsetzen: Seite 1 auf Seite 1, Seite 2 auf Seite 2 und so weiter.

> **Tipp:** Wähle in Mosaik Studio dasselbe Format wie dein Fotobuch und übernimm den Beschnitt (meist 3 mm), den dein Anbieter angibt. Dann sitzt jede Seite exakt.

## Funktionen

- **12 Mosaik-Layouts**, von bündigen Zeilen bis Kopfbild und Panorama
- **8 gängige Fotobuchformate** (klein, groß, XXL, jeweils hoch, quer und quadratisch), Druckauflösung 150, 200 oder 300 dpi
- **Druckgerecht:** Beschnittzugabe, Schnittmarken in der Vorschau, Rand zur Schnittkante, Steg zwischen den Bildern in frei wählbarer Farbe
- **Gesichter bleiben im Bild:** Gesichter werden erkannt und der Bildausschnitt so verschoben, dass niemandem der Kopf abgeschnitten wird
- **Auflösungs-Check:** Fotos, die im Druck unscharf würden (unter 150 dpi), werden markiert
- **KI-Hochskalierung** für genau diese Fotos, direkt auf deiner Grafikkarte (Real-ESRGAN), mit einem Klick zurück zum Original
- **Bearbeiten wie gewohnt:** Bilder per Ziehen tauschen, um 90° drehen, Ausschnitt wählen, ausblenden, Rückgängig mit Strg+Z
- **Beschriftung** mit Datum oder Dateiname, wenn gewünscht
- **Export** als ZIP, PDF (mit Beschnitt- und Endformat-Angabe) oder einzelne JPGs in voller Auflösung

## Datenschutz

Mosaik Studio läuft vollständig auf deinem Rechner. Fotos, Gesichtserkennung und KI-Hochskalierung verlassen ihn nie. Es gibt keine Uploads, kein Konto und keine Tracker, und nach dem Download braucht die App keine Internetverbindung. Die Gesichtserkennung findet nur die Position eines Gesichts, sie erkennt keine Personen.

## Download und Start

Die fertigen Dateien findest du unter [Releases](https://github.com/tobimachtdas/mosaik-studio/releases/latest).

### Windows 10 und 11

1. [Mosaik-Studio-Windows.zip](https://github.com/tobimachtdas/mosaik-studio/releases/latest/download/Mosaik-Studio-Windows.zip) herunterladen und entpacken.
2. `Mosaik Studio.exe` doppelklicken. Es ist keine Installation nötig.

Die App öffnet sich in einem eigenen Fenster und nutzt dafür Microsoft Edge, das in Windows bereits enthalten ist.

> Beim ersten Start kann Windows melden: „Der Computer wurde durch Windows geschützt“. Das liegt daran, dass die EXE nicht kostenpflichtig signiert ist. Klicke auf **Weitere Informationen** und dann **Trotzdem ausführen**. Wer lieber ganz ohne EXE arbeitet, nutzt die HTML-Datei aus dem Mac-Paket, sie funktioniert auch unter Windows.

### Mac: App im DMG (Intel und Apple Silicon)

1. [Mosaik-Studio-Mac-Universal.dmg](https://github.com/tobimachtdas/mosaik-studio/releases/latest/download/Mosaik-Studio-Mac-Universal.dmg) herunterladen und öffnen.
2. **Mosaik Studio.app** in den Programme-Ordner ziehen und starten.
3. Der native Starter öffnet die eingebettete App lokal in **Google Chrome** oder **Microsoft Edge**. Einer dieser Browser muss installiert sein.

Die App enthält einen universellen Starter für Intel und Apple Silicon. Build, eingebettete HTML-Datei und DMG wurden auf macOS-Runnern beider Architekturen geprüft. Ein vollständiger Fotobuch-Test auf beiden Mac-Typen wurde nicht durchgeführt.

**Signierung:** Die Mac-App ist nur ad-hoc signiert, nicht mit einer Apple Developer ID signiert und nicht von Apple notarisiert. Gatekeeper kann den ersten Start blockieren. Falls du dem Download vertraust, kannst du die App je nach macOS-Version unter **Systemeinstellungen → Datenschutz & Sicherheit** freigeben. Alternativ nutze das HTML-Paket unten.

### Mac, Windows und Linux: HTML-Paket ohne Starter

1. [Mosaik-Studio-Mac.zip](https://github.com/tobimachtdas/mosaik-studio/releases/latest/download/Mosaik-Studio-Mac.zip) herunterladen und entpacken.
2. `Mosaik Studio.html` mit **Google Chrome** oder **Microsoft Edge** öffnen (Rechtsklick, „Öffnen mit“).

Safari wurde nicht getestet. Grundfunktionen sollten laufen, für Gesichtserkennung und KI-Hochskalierung wird Chrome empfohlen.

## Häufige Fragen

**Mit welchen Fotobuchanbietern funktioniert das?**
Mit allen, die ein Layout mit einem Foto über die ganze Seite anbieten. Mosaik Studio ist ein unabhängiges Projekt und mit keinem Anbieter verbunden.

**Warum ist die Datei rund 3,7 MB groß?**
Das Modell für die Gesichtserkennung und das KI-Modell zum Hochskalieren stecken direkt in der Datei, damit alles ohne Internet funktioniert.

**Meine iPhone-Fotos werden nicht geladen.**
HEIC-Dateien kann der Browser nicht lesen. Stelle am iPhone unter Einstellungen › Kamera › Formate auf „Maximale Kompatibilität“ oder wandle die Bilder vorher in JPG um.

**Werden meine Einstellungen gespeichert?**
Ja, Layout, Format und Abstände merkt sich die App. Die Fotos selbst werden nicht gespeichert.

## Selbst bauen

Die komplette App ist eine einzige Datei: [`app/Mosaik Studio.html`](app/Mosaik%20Studio.html). Sie lässt sich direkt im Browser öffnen und bearbeiten.

Die Windows-EXE ist ein kleiner Starter in C#, der die HTML-Datei enthält und sie als App-Fenster öffnet. Gebaut wird sie mit dem C#-Compiler, der in Windows bereits vorhanden ist:

```bat
launcher\build.bat
```

Der Mac-Starter lässt sich auf macOS mit Xcode Command Line Tools über `bash launcher/macos/build.sh` bauen. Der Workflow [Mac-DMG bauen und prüfen](.github/workflows/macos-dmg.yml) prüft den Build auf Intel und Apple Silicon.

## Lizenz

Mosaik Studio steht unter der [MIT-Lizenz](LICENSE) und darf frei genutzt, verändert und weitergegeben werden.

Verwendete Bausteine, siehe [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md):
- [pico.js](https://github.com/nenadmarkus/picojs) und das Gesichtsmodell aus [pico](https://github.com/nenadmarkus/pico) von Nenad Markus, MIT-Lizenz
- [Real-ESRGAN](https://github.com/xinntao/Real-ESRGAN) (Modell realesr-general-x4v3) von Xintao Wang, BSD-3-Lizenz

---

<p align="center">
  Entwickelt von <a href="https://www.youtube.com/@tobimachtdas"><b>Tobimachtdas</b></a>. Wenn dir Mosaik Studio Geld gespart hat, freue ich mich über ein Abo auf YouTube.
</p>
