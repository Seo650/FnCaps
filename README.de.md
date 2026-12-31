# FnCaps

[English](README.md) | [한국어](README.ko.md) | [日本語](README.ja.md) | [简体中文](README.zh-Hans.md) | [繁體中文](README.zh-Hant.md) | [Українська](README.uk.md) | [Русский](README.ru.md) | [Français](README.fr.md) | [Español](README.es.md) | Deutsch

FnCaps ist eine Menüleisten-App für macOS für alle, die drei oder mehr Eingabequellen verwenden und das Wechseln zwischen ihnen als langsam empfinden.

<img src="docs/images/demo.gif" alt="Standard-macOS wechselt über fn in zwei Schritten durch Koreanisch, ABC und Japanisch, während FnCaps Koreanisch und Japanisch auf fn und ABC auf Caps Lock legt und jede Sprache sowie Ukrainisch, Russisch und ABC mit einem Tastendruck erreicht" width="760">

Auch vier Sprachen funktionieren: Mit zwei Sprachen pro Taste sind es höchstens zwei Tastendrücke, und eine Sprache mit eigenem Kurzbefehl erreichen Sie direkt.

<img src="docs/images/demo-four.gif" alt="Vier Sprachen auf fn (Koreanisch, Japanisch) und Caps Lock (ABC, Chinesisch Pinyin) in höchstens zwei Tastendrücken, danach wird Chinesisch auf den Kurzbefehl ⌥C gezogen, sodass fn, Caps Lock und ⌥C jede Sprache mit einem Tastendruck erreichen" width="760">

Auf fn, Caps Lock und zugewiesenen Kurzbefehlen können Sie jeweils bis zu 6 Eingabequellen ablegen, insgesamt bis zu 18.

```sh
brew install --cask Seo650/tap/fncaps
```

Oder laden Sie `FnCaps-x.y.z.dmg` von [GitHub Releases](https://github.com/Seo650/FnCaps/releases/latest) herunter (siehe [Installation](#installation) und [Erster Start](#erster-start) weiter unten).

macOS bietet eine Taste, die alle Eingabequellen nacheinander durchläuft. Bei drei oder mehr müssen Sie sie immer wieder drücken, bis die gewünschte Sprache erscheint, und wenn Sie eine zu weit gehen, müssen Sie die ganze Runde noch einmal drehen.

FnCaps verteilt Ihre Eingabequellen auf zwei Tasten: fn (🌐) und Caps Lock.

- Jede Taste hat ihre eigene Liste und wechselt nur innerhalb dieser Liste.
- Sie legen fest, welche Sprache auf welcher Taste liegt. Zum Beispiel Koreanisch und Japanisch auf fn und Englisch auf Caps Lock.
- Aus einer langen Liste werden zwei kurze. Mit den von FnCaps empfohlenen Belegungen ist jede Sprache bei drei Sprachen einen Tastendruck und bei vier Sprachen höchstens zwei Tastendrücke entfernt, sodass Ihr Tippen nicht unterbrochen wird.
- Bei mehr Sprachen können Sie einer Eingabequelle einen eigenen Kurzbefehl zuweisen und direkt zu ihr springen.
- Caps Lock wechselt ohne Verzögerung. Halten Sie die Taste, um Caps Lock wie gewohnt ein- oder auszuschalten.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/settings-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="docs/images/settings-light.png">
  <img alt="FnCaps-Einstellungen „Tasten & Sprachen“" src="docs/images/settings-light.png" width="760">
</picture>

> **Erster Start:** Bei der Installation über Homebrew erscheint „Dennoch öffnen“ nicht. Wenn Sie die DMG-Datei direkt herunterladen, verlangt macOS beim ersten Start „Dennoch öffnen“, da FnCaps nicht von Apple notarisiert ist. Öffnen Sie Systemeinstellungen > Datenschutz & Sicherheit und klicken Sie auf „Dennoch öffnen“. Die Schritte stehen unter [Dennoch öffnen](#open-anyway).

> FnCaps befindet sich bis 1.0 in der frühen Entwicklung.

## Voraussetzungen

- macOS 14 Sonoma oder neuer, Apple silicon oder Intel. Getestet unter macOS 27. Unter macOS 14 bis 26 sollte FnCaps ebenfalls funktionieren, ist dort aber nicht getestet. Wenn etwas nicht funktioniert, eröffnen Sie bitte ein [Issue](https://github.com/Seo650/FnCaps/issues) oder nutzen Sie „Problem melden“ in FnCaps.
- Bedienungshilfen-Berechtigung. FnCaps benötigt sie, um fn- und Caps-Lock-Tastendrücke zu erkennen. Unter macOS 27.3 oder neuer öffnen Sie Systemeinstellungen > Datenschutz & Sicherheit > Umgehen von Schutzfunktionen für System und Apps, klicken auf +, fügen FnCaps hinzu und wählen „Schutzfunktionen des Systems umgehen“.

## Installation

### Homebrew (empfohlen)

```sh
brew install --cask Seo650/tap/fncaps
```

Wenn Homebrew fragt, ob Sie diesem Cask vertrauen, drücken Sie `y`.

Bei der Installation über Homebrew wird das macOS-Quarantäne-Attribut von `FnCaps.app` entfernt, sodass „Dennoch öffnen“ nicht erscheint.

### GitHub Releases

1. Laden Sie die neueste `FnCaps-x.y.z.dmg` von [Releases](https://github.com/Seo650/FnCaps/releases/latest) herunter.
2. Öffnen Sie sie.
3. Ziehen Sie `FnCaps.app` in den Ordner `Applications`.

## Erster Start

<a id="open-anyway"></a>

### Dennoch öffnen

Wenn Sie FnCaps über Homebrew installiert haben, können Sie diesen Abschnitt überspringen. Bei direktem Download der DMG-Datei ist FnCaps mit einem eigenen Zertifikat signiert und nicht von Apple notarisiert, sodass macOS beim ersten Start „Dennoch öffnen“ verlangt. Danach öffnet sich FnCaps normal.

1. Öffnen Sie FnCaps (oder die DMG-Datei, falls macOS sie blockiert). macOS meldet, dass sie nicht überprüft werden kann. Klicken Sie auf „Fertig“.
2. Öffnen Sie Systemeinstellungen > Datenschutz & Sicherheit.
3. Klicken Sie unter „Sicherheit“ auf „Dennoch öffnen“.
4. Geben Sie Ihr Passwort ein oder verwenden Sie Touch ID, und klicken Sie dann auf „Öffnen“.

Die Schaltfläche „Dennoch öffnen“ erscheint erst nach einem blockierten Start und bleibt etwa eine Stunde lang sichtbar. Wenn sie fehlt, öffnen Sie FnCaps erneut. Wenn Sie die Befehlszeile bevorzugen, hebt Folgendes die Blockierung auf:

```sh
xattr -dr com.apple.quarantine /Applications/FnCaps.app
```

### Einrichtung

Beim Öffnen führt FnCaps Sie durch die Bedienungshilfen-Berechtigung und die Tastenbelegung. FnCaps benötigt die Berechtigung, um fn- und Caps-Lock-Tastendrücke zu erkennen. Alles lässt sich später in den Einstellungen von FnCaps ändern.

Unter macOS 27.3 oder neuer erscheint FnCaps nicht von selbst in der Liste. Öffnen Sie Systemeinstellungen > Datenschutz & Sicherheit > Umgehen von Schutzfunktionen für System und Apps, klicken Sie auf +, wählen Sie FnCaps unter „Zuletzt angefordert“ und dann links „Schutzfunktionen des Systems umgehen“ (nicht „Apps“). Klicken Sie im aufgeklappten Blatt auf jeder Zeile auf „OK“ und dann auf „Umgehen der Schutzfunktionen für System und Apps erlauben“ (Passwort oder Touch ID). Unter macOS 14 bis 27.2 schalten Sie FnCaps in der Liste der Bedienungshilfen ein.

## Updates

FnCaps prüft einmal täglich auf eine neue Version. Um sie zu installieren, öffnen Sie die Einstellungen von FnCaps, gehen Sie zu „Über FnCaps“ und klicken Sie auf „Aktualisieren“. Erst mit dem Klick auf „Aktualisieren“ wird etwas installiert. Homebrew-Nutzer aktualisieren auf demselben Weg.

Updates erhalten die Bedienungshilfen-Berechtigung, weil jede Version mit demselben Zertifikat signiert ist.

## Was FnCaps sendet

FnCaps zeichnet nicht auf, was Sie tippen. Es verbindet sich in zwei Fällen mit dem Internet.

- Update-Prüfung: Einmal täglich fragt FnCaps bei der GitHub-API nach der neuesten Version. Die Anfrage enthält die App-Version und nichts weiter über Sie.
- Problem melden: Bis Sie auf „Senden“ klicken, wird nichts gesendet. Eine Meldung enthält Ihre Nachricht, Ihre E-Mail-Adresse, falls Sie eine eingeben, die App- und macOS-Versionen, das Mac-Modell, die Tastaturart, Ihre FnCaps-Einstellungen, Ihre Eingabequellen, das aktuelle Aktivitätsprotokoll und eine zufällige Installationsnummer, die nur für das Tageslimit verwendet wird. Sie enthält nicht, was Sie tippen, keine Seriennummern und keine anderen Gerätekennungen. Sie können alles vor dem Senden lesen. Meldungen werden in einem privaten Repository gespeichert, das nur der Entwickler lesen kann.
- Meldelimits: fünf Meldungen pro Tag je Installation und fünf pro Minute von einer Netzwerkadresse.

## Bekannte Einschränkungen

- Passwortfelder: macOS hält Passwortfelder auf Englisch, daher wechselt FnCaps dort die Sprache nicht, und Halten von Caps Lock schaltet die Feststelltaste nicht ein.
- Control+Space: wechselt die Eingabequelle nicht, solange FnCaps eingeschaltet ist. Es funktioniert wieder, wenn FnCaps ausgeschaltet oder beendet wird.
- Sprachindikator: Wenn Sie die Tasten schnell drücken, kann der kleine Indikator, den macOS neben dem Cursor anzeigt, eine andere Sprache zeigen als die verwendete. Die Menüleiste zeigt die richtige.
- Englisches Layout: FnCaps behandelt ABC und U.S. als Englisch. ABC – AZERTY und ABC – QWERTZ zählen als Französisch und Deutsch.
- Karabiner-Elements und gksdud: Diese Apps ändern dieselben Tasten. Eine Karabiner-Regel, die `caps_lock` verwendet, nimmt die Taste an sich, bevor FnCaps sie sieht. FnCaps zeigt eine Warnung, solange eine der beiden läuft.
- Nicht getestet, sollte aber funktionieren: das Trennen und erneute Anschließen einer externen Tastatur, macOS 14 bis 26 und Macs außer einem MacBook Air mit Apple silicon.

## Wiederherstellung

Wenn Caps Lock nicht mehr funktioniert:

- Wählen Sie in FnCaps „Tasten wiederherstellen“ über das Menüleistensymbol oder klicken Sie in Einstellungen > Allgemein auf „Jetzt wiederherstellen“. Damit werden Caps Lock und der Eingabequellen-Kurzbefehl in den Zustand vor FnCaps zurückversetzt.
- Wenn FnCaps nicht läuft, zum Beispiel nach einem Absturz, kann Caps Lock umbelegt bleiben und nichts tun. Heben Sie die Umbelegung im Terminal auf, und öffnen Sie FnCaps erneut:

  ```sh
  hidutil property --set '{"UserKeyMapping":[]}'
  ```

- Wenn Sie dieses Repository geklont haben, hebt das Skript die Umbelegung auf und stellt auch den Eingabequellen-Kurzbefehl wieder her:

  ```sh
  scripts/caps-recover.sh --restore
  ```

Wenn Control+Space nach dem Beenden von FnCaps weiterhin keine Eingabequelle wechselt, prüfen Sie Systemeinstellungen > Tastatur > Tastaturkurzbefehle > Eingabequellen > „Die vorherige Eingabequelle auswählen“. „Tasten wiederherstellen“ setzt sie in den Zustand vor FnCaps zurück.

## Deinstallation

Beenden Sie zuerst FnCaps. Das Beenden setzt Caps Lock und den Eingabequellen-Kurzbefehl in den Zustand davor zurück. Führen Sie dann aus:

```sh
brew uninstall --cask fncaps
```

Oder verschieben Sie `FnCaps.app` von `/Applications` in den Papierkorb. Um auch die Einstellungen zu entfernen, verwenden Sie `brew uninstall --zap --cask fncaps`.

## Aus dem Quellcode bauen

```sh
swift build
scripts/build-app.sh
```

`scripts/build-app.sh` erstellt `build/FnCaps.app`. Es signiert mit dem Zertifikat „FnCaps Dev Local“, wenn eines vorhanden ist, andernfalls mit einer Ad-hoc-Signatur. Bei einer Ad-hoc-Signatur fragt macOS nach jedem Build erneut nach der Bedienungshilfen-Berechtigung. `scripts/make-local-identity.sh` erstellt das lokale Zertifikat.

## Mitwirken

Issues und Pull Requests sind willkommen. Die App und diese README sind in zehn Sprachen übersetzt. Die meisten Übersetzungen wurden nicht von Muttersprachlern geprüft, daher sind Korrekturen an Übersetzungen besonders willkommen.

## Lizenz

MIT. Siehe [LICENSE](LICENSE).
