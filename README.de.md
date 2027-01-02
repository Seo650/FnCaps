<div align="center">

<img src="docs/images/readme/icon.png" alt="FnCaps" width="128">

# FnCaps

**Sprachen auf dem Mac mit zwei Tasten wechseln: fn und Caps Lock**

Eine Menüleisten-App für alle, die drei oder mehr Eingabequellen nutzen. Kostenlos und Open Source, macOS 14 oder neuer.

<a href="https://github.com/Seo650/FnCaps/releases/latest"><img src="docs/images/readme/btn-download.png" alt="Für Mac laden" height="48"></a>&nbsp;&nbsp;<a href="#homebrew"><img src="docs/images/readme/btn-brew.png" alt="Homebrew" height="48"></a>

[English](README.md) | [한국어](README.ko.md) | [日本語](README.ja.md) | [简体中文](README.zh-Hans.md) | [繁體中文](README.zh-Hant.md) | [Українська](README.uk.md) | [Русский](README.ru.md) | [Français](README.fr.md) | [Español](README.es.md) | Deutsch

</div>

FnCaps verteilt Ihre Eingabequellen auf zwei Tasten: fn (🌐) und Caps Lock.

<img src="docs/images/readme/hero.png" alt="MacBook-Tastatur mit ABC auf Caps Lock sowie Koreanisch und Japanisch auf fn" width="100%">

## Was am macOS-Standard stört

- Englisch liegt schon auf Caps Lock, kommt aber auch auf fn vor.
- fn folgt der zuletzt genutzten Reihenfolge, deshalb führt derselbe Tastendruck aus derselben Sprache jedes Mal woanders hin.
- Einmal zu weit, und Sie müssen die ganze Runde drehen.

<img src="docs/images/demo-macos.gif" alt="macOS-Standard mit vier Sprachen: ABC liegt auf Caps Lock und auf fn, ein Druck auf fn führt von Koreanisch zu Japanisch und später zu Chinesisch, und wer Koreanisch einmal verpasst, braucht drei weitere Tastendrücke zurück" width="100%">

## Drei Sprachen, immer ein Tastendruck

Sie entscheiden, welche Sprache auf welcher Taste liegt: zwei auf fn und eine auf Caps Lock oder umgekehrt. In beiden Fällen erreichen Sie die zwei anderen Sprachen immer mit einem einzigen Tastendruck, und die festgelegte Reihenfolge bleibt gleich.

<img src="docs/images/demo.gif" alt="FnCaps mit Koreanisch und Japanisch auf fn und ABC auf Caps Lock, danach ABC und Koreanisch auf Caps Lock und Japanisch auf fn, wobei jede Sprache in beiden Fällen mit einem Tastendruck erreichbar ist" width="100%">

## Vier Sprachen, höchstens zwei Tastendrücke

Zwei zu zwei aufgeteilt, erreichen Sie jede Sprache mit höchstens zwei Tastendrücken. Weisen Sie einer häufig genutzten Sprache einen beliebigen Kurzbefehl zu, um direkt dorthin zu springen (unten am Beispiel ⌥C).

<img src="docs/images/demo-four.gif" alt="Vier Sprachen auf fn (Koreanisch, Japanisch) und Caps Lock (ABC, Chinesisch Pinyin) in höchstens zwei Tastendrücken, danach wird Chinesisch auf den Kurzbefehl ⌥C gezogen, sodass fn, Caps Lock und ⌥C jede Sprache mit einem Tastendruck erreichen" width="100%">

## Bis zu 18 Eingabequellen

Auf fn, Caps Lock und zugewiesenen Kurzbefehlen lassen sich jeweils bis zu 6 Eingabequellen ablegen. Ein Kurzbefehl besteht aus mindestens einer Taste aus ⌃ ⌥ ⇧ ⌘ plus einer weiteren Taste.

<img src="docs/images/readme/slots.png" alt="Jeweils sechs Eingabequellen auf Caps Lock, fn und zugewiesenen Kurzbefehlen mit ⌃ ⌥ ⇧ ⌘" width="100%">

## Anordnen durch Ziehen

Ziehen Sie jede Sprache in den Einstellungen auf die gewünschte Taste und Position. FnCaps schlägt auch empfohlene Belegungen vor.

<img src="docs/images/demo-settings.gif" alt="Sprachen werden in den FnCaps-Einstellungen zwischen Caps Lock und fn gezogen und neu geordnet" width="100%">

## Ihre Tasten behalten ihre Aufgaben

<table>
  <tr>
    <td width="33%" align="center" valign="top"><img src="docs/images/readme/tile-hold.png" alt="Caps-Lock-Taste mit leuchtender grüner LED" width="100%"><br><b>Halten für Caps Lock</b><br>Halten Sie die Taste, um Caps Lock ein- oder auszuschalten.</td>
    <td width="33%" align="center" valign="top"><img src="docs/images/readme/tile-fkeys.png" alt="fn-Taste und F5-Taste" width="100%"><br><b>fn-Kombinationen funktionieren weiter</b><br>fn+F1 bis F12 verhalten sich wie gewohnt.</td>
    <td width="33%" align="center" valign="top"><img src="docs/images/readme/tile-private.png" alt="Taste mit Vorhängeschloss" width="100%"><br><b>Ihre Eingaben werden nicht aufgezeichnet</b><br>Der gesamte Quellcode ist öffentlich.</td>
  </tr>
</table>

## Installation

<a id="homebrew"></a>

### Homebrew

```sh
brew install --cask Seo650/tap/fncaps
```

Wenn Homebrew fragt, ob Sie diesem Cask vertrauen, drücken Sie `y`.

Bei der Installation über Homebrew wird das macOS-Quarantäne-Attribut von `FnCaps.app` entfernt, sodass „Dennoch öffnen“ nicht erscheint.

### GitHub Releases

1. Laden Sie die neueste `FnCaps-x.y.z.dmg` von [Releases](https://github.com/Seo650/FnCaps/releases/latest) herunter.
2. Öffnen Sie sie.
3. Ziehen Sie `FnCaps.app` in den Ordner `Applications`.

> **Erster Start:** Bei der Installation über Homebrew erscheint „Dennoch öffnen“ nicht. Wenn Sie die DMG-Datei direkt herunterladen, verlangt macOS beim ersten Start „Dennoch öffnen“, da FnCaps nicht von Apple notarisiert ist. Öffnen Sie Systemeinstellungen > Datenschutz & Sicherheit und klicken Sie auf „Dennoch öffnen“. Die Schritte stehen unter [Dennoch öffnen](#open-anyway).

> FnCaps befindet sich bis 1.0 in der frühen Entwicklung.

## Erster Start

Beim Öffnen führt FnCaps Sie durch die Bedienungshilfen-Berechtigung und die Tastenbelegung. FnCaps benötigt die Berechtigung, um fn- und Caps-Lock-Tastendrücke zu erkennen. Alles lässt sich später in den Einstellungen von FnCaps ändern.

Unter macOS 27.3 oder neuer erscheint FnCaps nicht von selbst in der Liste. Öffnen Sie Systemeinstellungen > Datenschutz & Sicherheit > Umgehen von Schutzfunktionen für System und Apps, klicken Sie auf +, wählen Sie FnCaps unter „Zuletzt angefordert“ und dann links „Schutzfunktionen des Systems umgehen“ (nicht „Apps“). Klicken Sie im aufgeklappten Blatt auf jeder Zeile auf „OK“ und dann auf „Umgehen der Schutzfunktionen für System und Apps erlauben“ (Passwort oder Touch ID). Unter macOS 14 bis 27.2 schalten Sie FnCaps in der Liste der Bedienungshilfen ein.

## Voraussetzungen

- macOS 14 Sonoma oder neuer, Apple silicon oder Intel. Getestet unter macOS 27. Unter macOS 14 bis 26 sollte FnCaps ebenfalls funktionieren, ist dort aber nicht getestet. Wenn etwas nicht funktioniert, eröffnen Sie bitte ein [Issue](https://github.com/Seo650/FnCaps/issues) oder nutzen Sie „Problem melden“ in FnCaps.
- Bedienungshilfen-Berechtigung. FnCaps benötigt sie, um fn- und Caps-Lock-Tastendrücke zu erkennen. Unter macOS 27.3 oder neuer öffnen Sie Systemeinstellungen > Datenschutz & Sicherheit > Umgehen von Schutzfunktionen für System und Apps, klicken auf +, fügen FnCaps hinzu und wählen „Schutzfunktionen des Systems umgehen“.

## Mehr

<a id="open-anyway"></a>

<details>
<summary><b>Dennoch öffnen</b></summary>

Wenn Sie FnCaps über Homebrew installiert haben, können Sie diesen Abschnitt überspringen. Bei direktem Download der DMG-Datei ist FnCaps mit einem eigenen Zertifikat signiert und nicht von Apple notarisiert, sodass macOS beim ersten Start „Dennoch öffnen“ verlangt. Danach öffnet sich FnCaps normal.

1. Öffnen Sie FnCaps (oder die DMG-Datei, falls macOS sie blockiert). macOS meldet, dass sie nicht überprüft werden kann. Klicken Sie auf „Fertig“.
2. Öffnen Sie Systemeinstellungen > Datenschutz & Sicherheit.
3. Klicken Sie unter „Sicherheit“ auf „Dennoch öffnen“.
4. Geben Sie Ihr Passwort ein oder verwenden Sie Touch ID, und klicken Sie dann auf „Öffnen“.

Die Schaltfläche „Dennoch öffnen“ erscheint erst nach einem blockierten Start und bleibt etwa eine Stunde lang sichtbar. Wenn sie fehlt, öffnen Sie FnCaps erneut. Wenn Sie die Befehlszeile bevorzugen, hebt Folgendes die Blockierung auf:

```sh
xattr -dr com.apple.quarantine /Applications/FnCaps.app
```

</details>

<details>
<summary><b>Updates</b></summary>

FnCaps prüft einmal täglich auf eine neue Version. Um sie zu installieren, öffnen Sie die Einstellungen von FnCaps, gehen Sie zu „Über FnCaps“ und klicken Sie auf „Aktualisieren“. Erst mit dem Klick auf „Aktualisieren“ wird etwas installiert. Homebrew-Nutzer aktualisieren auf demselben Weg.

Updates erhalten die Bedienungshilfen-Berechtigung, weil jede Version mit demselben Zertifikat signiert ist.

</details>

<details>
<summary><b>Was FnCaps sendet</b></summary>

FnCaps zeichnet nicht auf, was Sie tippen. Es verbindet sich in zwei Fällen mit dem Internet.

- Update-Prüfung: Einmal täglich fragt FnCaps bei der GitHub-API nach der neuesten Version. Die Anfrage enthält die App-Version und nichts weiter über Sie.
- Problem melden: Bis Sie auf „Senden“ klicken, wird nichts gesendet. Eine Meldung enthält Ihre Nachricht, Ihre E-Mail-Adresse, falls Sie eine eingeben, die App- und macOS-Versionen, das Mac-Modell, die Tastaturart, Ihre FnCaps-Einstellungen, Ihre Eingabequellen, das aktuelle Aktivitätsprotokoll und eine zufällige Installationsnummer, die nur für das Tageslimit verwendet wird. Sie enthält nicht, was Sie tippen, keine Seriennummern und keine anderen Gerätekennungen. Sie können alles vor dem Senden lesen. Meldungen werden in einem privaten Repository gespeichert, das nur der Entwickler lesen kann.
- Meldelimits: fünf Meldungen pro Tag je Installation und fünf pro Minute von einer Netzwerkadresse.

</details>

<details>
<summary><b>Bekannte Einschränkungen</b></summary>

- Passwortfelder: macOS hält Passwortfelder auf Englisch, daher wechselt FnCaps dort die Sprache nicht, und Halten von Caps Lock schaltet die Feststelltaste nicht ein.
- Kurzbefehl „Die vorherige Eingabequelle auswählen“ (Standard: Control+Space): wird vorübergehend geändert, solange der Wechsel per Caps Lock aktiv ist – auch in ausgenommenen Apps. Er wird wiederhergestellt, wenn FnCaps ausgeschaltet, beendet oder die Caps-Lock-Liste geleert wird.
- Sprachindikator: Wenn Sie die Tasten schnell drücken, kann der kleine Indikator, den macOS neben dem Cursor anzeigt, eine andere Sprache zeigen als die verwendete. Die Menüleiste zeigt die richtige.
- Englisches Layout: FnCaps behandelt ABC und U.S. als Englisch. ABC – AZERTY und ABC – QWERTZ zählen als Französisch und Deutsch.
- Karabiner-Elements und gksdud: Diese Apps ändern dieselben Tasten. Eine Karabiner-Regel, die `caps_lock` verwendet, nimmt die Taste an sich, bevor FnCaps sie sieht. FnCaps zeigt eine Warnung, solange eine der beiden läuft.
- Nicht getestet, sollte aber funktionieren: das Trennen und erneute Anschließen einer externen Tastatur, macOS 14 bis 26 und Macs außer einem MacBook Air mit Apple silicon.

</details>

<details>
<summary><b>Wiederherstellung</b></summary>

Wenn Caps Lock nicht mehr funktioniert:

- Wählen Sie in FnCaps „FnCaps ausschalten & Tasten wiederherstellen“ über das Menüleistensymbol oder klicken Sie in Einstellungen > Allgemein auf „Jetzt wiederherstellen“. Damit wird FnCaps ausgeschaltet und Caps Lock sowie der Eingabequellen-Kurzbefehl werden zurückgesetzt; zum Weiterverwenden schalten Sie FnCaps wieder ein.
- Wenn FnCaps nicht läuft, zum Beispiel nach einem Absturz, kann Caps Lock umbelegt bleiben und nichts tun. Heben Sie die Umbelegung im Terminal auf, und öffnen Sie FnCaps erneut:

  ```sh
  hidutil property --set '{"UserKeyMapping":[]}'
  ```

- Wenn Sie dieses Repository geklont haben, hebt das Skript die Umbelegung auf und stellt auch den Eingabequellen-Kurzbefehl wieder her:

  ```sh
  scripts/caps-recover.sh --restore
  ```

Wenn Control+Space nach dem Beenden von FnCaps weiterhin keine Eingabequelle wechselt, prüfen Sie Systemeinstellungen > Tastatur > Tastaturkurzbefehle > Eingabequellen > „Die vorherige Eingabequelle auswählen“. „FnCaps ausschalten & Tasten wiederherstellen“ setzt sie in den Zustand vor FnCaps zurück.

</details>

<details>
<summary><b>Deinstallation</b></summary>

Beenden Sie zuerst FnCaps. Das Beenden setzt Caps Lock und den Eingabequellen-Kurzbefehl in den Zustand davor zurück. Führen Sie dann aus:

```sh
brew uninstall --cask fncaps
```

Oder verschieben Sie `FnCaps.app` von `/Applications` in den Papierkorb. Um auch die Einstellungen zu entfernen, verwenden Sie `brew uninstall --zap --cask fncaps`.

</details>

<details>
<summary><b>Aus dem Quellcode bauen</b></summary>

```sh
swift build
scripts/build-app.sh
```

`scripts/build-app.sh` erstellt `build/FnCaps.app`. Es signiert mit dem Zertifikat „FnCaps Dev Local“, wenn eines vorhanden ist, andernfalls mit einer Ad-hoc-Signatur. Bei einer Ad-hoc-Signatur fragt macOS nach jedem Build erneut nach der Bedienungshilfen-Berechtigung. `scripts/make-local-identity.sh` erstellt das lokale Zertifikat.

</details>

## Mitwirken

Issues und Pull Requests sind willkommen.

- **Problem melden:** Eröffnen Sie ein [Issue](https://github.com/Seo650/FnCaps/issues) oder nutzen Sie „Problem melden“ in den FnCaps-Einstellungen.
- **Übersetzung korrigieren:** Die App und diese README sind in zehn Sprachen übersetzt. Die meisten Übersetzungen wurden nicht von Muttersprachlern geprüft, daher sind Korrekturen an Übersetzungen besonders willkommen.
- **Stern vergeben:** Ein [GitHub-Stern](https://github.com/Seo650/FnCaps) hilft anderen dabei, FnCaps zu finden.

## Einen Kaffee ausgeben

FnCaps ist kostenlos. Ohne KI gäbe es diese App nicht, und die KI-Abos übersteigen meine Kaffeeausgaben schon lange. Ein Kaffee hilft dabei, die Rechnung zu decken.

<a href="https://buymeacoffee.com/seo650"><img src="docs/images/readme/btn-coffee.png" alt="Buy Me a Coffee" height="48"></a>

## Lizenz

MIT. Siehe [LICENSE](LICENSE).
