# homebrew-tap

Official Homebrew repository for Joerg Brors' macOS applications and command-line utilities.
Offizielles Homebrew-Repository für die macOS-Programme und Kommandozeilenwerkzeuge von Joerg Brors.

[English](#english) · [Deutsch](#deutsch)

## English

### Applications

| Application | Cask | Version | macOS | CPU | Links |
| --- | --- | --- | --- | --- | --- |
| MacSnip – menu bar screenshot tool with on-device image descriptions | `macsnip` | <!-- version:macsnip -->1.2.0<!-- /version --> | 14 Sonoma or newer | Apple silicon | [Repository](https://github.com/JoergBrors/mac-snip) · [Releases](https://github.com/JoergBrors/mac-snip/releases) |

### Command-line utilities

None yet.

### Install

```bash
brew tap joergbrors/tap
brew trust --cask joergbrors/tap/macsnip
brew install --cask joergbrors/tap/macsnip
```

Homebrew loads packages from third-party taps only after you trust them
([Tap trust](https://docs.brew.sh/Tap-Trust)). A tap's Ruby code runs on your Mac: read the cask first. The command
above trusts only this cask. Older Homebrew versions have no `brew trust`; skip that line.

MacSnip needs the *Screen Recording* permission on first start; reopen it afterwards.

### Update

```bash
brew update
brew upgrade --cask joergbrors/tap/macsnip
```

### Uninstall

```bash
brew uninstall --cask joergbrors/tap/macsnip
```

Uninstalling quits the application and removes it. Settings, image history and saved screenshots stay on your Mac.

### Signing and notarization

MacSnip releases are signed with Apple Developer ID (team `5QH4WD6887`) and notarized by Apple. Homebrew verifies
the SHA-256 checksum of each download. Check an installation yourself:

```bash
codesign --verify --deep --strict /Applications/MacSnip.app
spctl -a -vv /Applications/MacSnip.app
```

### Troubleshooting

| Problem | Remedy |
| --- | --- |
| "Refusing to load … from untrusted tap" | run the `brew trust` command above |
| "It seems there is already an App at /Applications/MacSnip.app" | MacSnip was installed by hand: quit it, move it to the Trash, install again (your data stays) |
| Checksum mismatch | `brew update`, then retry; if it persists, report it and do not install |
| Screenshots fail after switching from a development build | `tccutil reset ScreenCapture app.macsnip.MacSnip`, grant again |

### Report a bug

Installation problems: [issues of this tap](https://github.com/JoergBrors/homebrew-tap/issues). Problems with an
application: the issues of its repository. Security: see [SECURITY.md](SECURITY.md).

### Adding applications

See [CONTRIBUTING.md](CONTRIBUTING.md).

## Deutsch

### Programme

| Programm | Cask | Version | macOS | Prozessor | Links |
| --- | --- | --- | --- | --- | --- |
| MacSnip – Bildschirmfoto-Werkzeug für die Menüleiste mit Bildbeschreibung auf dem Mac | `macsnip` | <!-- version:macsnip -->1.2.0<!-- /version --> | 14 Sonoma oder neuer | Apple-Chip | [Repository](https://github.com/JoergBrors/mac-snip) · [Releases](https://github.com/JoergBrors/mac-snip/releases) |

### Kommandozeilenwerkzeuge

Noch keine.

### Installation

```bash
brew tap joergbrors/tap
brew trust --cask joergbrors/tap/macsnip
brew install --cask joergbrors/tap/macsnip
```

Homebrew lädt Pakete aus fremden Taps erst, nachdem du ihnen vertraut hast
([Tap Trust](https://docs.brew.sh/Tap-Trust)). Der Ruby-Code eines Taps läuft auf deinem Mac: Lies den Cask vorher.
Der Befehl vertraut nur diesem Cask. Ältere Homebrew-Versionen kennen `brew trust` nicht; dann die Zeile auslassen.

MacSnip benötigt beim ersten Start die Berechtigung *Bildschirmaufnahme*; danach neu öffnen.

### Aktualisieren

```bash
brew update
brew upgrade --cask joergbrors/tap/macsnip
```

### Deinstallieren

```bash
brew uninstall --cask joergbrors/tap/macsnip
```

Die Deinstallation beendet das Programm und entfernt es. Einstellungen, Bildverlauf und gespeicherte
Bildschirmfotos bleiben erhalten.

### Signierung und Notarisierung

MacSnip-Releases sind mit der Apple Developer ID (Team `5QH4WD6887`) signiert und von Apple notarisiert. Homebrew
prüft die SHA-256-Prüfsumme jedes Downloads. Eine Installation selbst prüfen:

```bash
codesign --verify --deep --strict /Applications/MacSnip.app
spctl -a -vv /Applications/MacSnip.app
```

### Fehlerbehebung

| Problem | Abhilfe |
| --- | --- |
| „Refusing to load … from untrusted tap“ | den Befehl `brew trust` von oben ausführen |
| „It seems there is already an App at /Applications/MacSnip.app“ | MacSnip wurde von Hand installiert: beenden, in den Papierkorb legen, neu installieren (Daten bleiben) |
| Prüfsumme stimmt nicht | `brew update` und erneut versuchen; bleibt es dabei, melden und nicht installieren |
| Aufnahmen scheitern nach Wechsel von einer Entwicklerversion | `tccutil reset ScreenCapture app.macsnip.MacSnip`, neu erlauben |

### Fehler melden

Installationsprobleme: [Issues dieses Taps](https://github.com/JoergBrors/homebrew-tap/issues). Probleme mit einem
Programm: die Issues seines Repositorys. Sicherheit: siehe [SECURITY.md](SECURITY.md).

### Weitere Programme hinzufügen

Siehe [CONTRIBUTING.md](CONTRIBUTING.md).

## License / Lizenz

[MIT](LICENSE). Each application has its own license. Jedes Programm hat seine eigene Lizenz.
