<div align="center">

<img src="docs/images/readme/icon.png" alt="FnCaps" width="128">

# FnCaps

**Switch languages on your Mac with two keys, fn and Caps Lock**

A menu bar app for people who type with three or more input sources. Free and open source, macOS 14 or later.

<a href="https://github.com/Seo650/FnCaps/releases/latest"><img src="docs/images/readme/btn-download.png" alt="Download for Mac" height="48"></a>&nbsp;&nbsp;<a href="#homebrew"><img src="docs/images/readme/btn-brew.png" alt="Homebrew" height="48"></a>

English | [한국어](README.ko.md) | [日本語](README.ja.md) | [简体中文](README.zh-Hans.md) | [繁體中文](README.zh-Hant.md) | [Українська](README.uk.md) | [Русский](README.ru.md) | [Français](README.fr.md) | [Español](README.es.md) | [Deutsch](README.de.md)

</div>

FnCaps splits your input sources between two keys, fn (🌐) and Caps Lock.

<img src="docs/images/readme/hero.png" alt="MacBook keyboard with ABC on Caps Lock and Korean and Japanese on fn" width="100%">

## Why the macOS default is awkward

- English is already on Caps Lock, yet it comes up on fn as well.
- fn follows recent use, so the same press from the same language can take you somewhere different each time.
- Go one language too far and you have to go all the way round.

<img src="docs/images/demo-macos.gif" alt="Default macOS on four languages: ABC sits on both Caps Lock and fn, one fn press from Korean goes to Japanese and later to Chinese, and passing Korean once takes three more presses to get back" width="100%">

## Three languages, always one press

You decide which language goes on which key: two on fn and one on Caps Lock, or the other way round. Either way, the other two languages are always a single press away, and the order stays as you set it.

<img src="docs/images/demo.gif" alt="FnCaps with Korean and Japanese on fn and ABC on Caps Lock, then ABC and Korean on Caps Lock and Japanese on fn, reaching every language in one press both ways" width="100%">

## Four languages, two presses at most

Split them two and two, and any language is at most two presses away. Give the one you use often any shortcut you like and go straight to it (⌥C in this example).

<img src="docs/images/demo-four.gif" alt="Four languages split across fn for Korean and Japanese and Caps Lock for ABC and Chinese Pinyin in up to two presses, then dragging Chinese to Option-C so fn, Caps Lock, and Option-C each reach their language in one press" width="100%">

## Up to 18 input sources

Keep up to 6 each on fn, on Caps Lock and in assigned shortcuts. A shortcut can be any key combined with one or more of ⌃ ⌥ ⇧ ⌘.

<img src="docs/images/readme/slots.png" alt="Six input sources each on Caps Lock, fn and assigned shortcuts using ⌃ ⌥ ⇧ ⌘" width="100%">

## Drag to arrange

Drag each language to the key and position you want in Settings. FnCaps suggests layouts too.

<img src="docs/images/demo-settings.gif" alt="Dragging languages between Caps Lock and fn and changing their order in FnCaps settings" width="100%">

## Your keys keep their jobs

<table>
  <tr>
    <td width="33%" align="center" valign="top"><img src="docs/images/readme/tile-hold.png" alt="Caps Lock key with its green light on" width="100%"><br><b>Hold for Caps Lock</b><br>Hold the key to turn Caps Lock on or off.</td>
    <td width="33%" align="center" valign="top"><img src="docs/images/readme/tile-fkeys.png" alt="fn key and F5 key" width="100%"><br><b>fn combinations still work</b><br>fn+F1 to F12 behave as usual.</td>
    <td width="33%" align="center" valign="top"><img src="docs/images/readme/tile-private.png" alt="Key with a padlock" width="100%"><br><b>What you type is not recorded</b><br>All of the source code is public.</td>
  </tr>
</table>

## Install

<a id="homebrew"></a>

### Homebrew

```sh
brew install --cask Seo650/tap/fncaps
```

If Homebrew asks whether you trust this cask, press `y`.

Installing with Homebrew removes the macOS quarantine attribute from `FnCaps.app`, so Open Anyway does not appear.

### GitHub Releases

1. Download the latest `FnCaps-x.y.z.dmg` from [Releases](https://github.com/Seo650/FnCaps/releases/latest).
2. Open it.
3. Drag `FnCaps.app` into the `Applications` folder.

> **First launch:** Installing with Homebrew does not show Open Anyway. If you download the DMG directly, macOS asks for Open Anyway on first launch because FnCaps is not notarized by Apple. Open System Settings > Privacy & Security and click Open Anyway. The steps are in [Open Anyway](#open-anyway).

> FnCaps is in early development until 1.0.

## First launch

When FnCaps opens, it walks you through the Accessibility permission and the key layout. FnCaps needs the permission to notice fn and Caps Lock presses. You can change everything later in the FnCaps settings.

On macOS 27.3 or later, FnCaps does not appear in the list by itself. In System Settings > Privacy & Security > System & App Protection Override, click +, pick FnCaps under Recently Requested, then choose Override System Protections on the left (not Choose Apps). In the expanded sheet, click OK on each row, then Allow System & App Protection Override (password or Touch ID). On macOS 14 to 27.2, turn on FnCaps in the Accessibility list.

## Requirements

- macOS 14 Sonoma or later, Apple silicon or Intel. Tested on macOS 27. It should also work on macOS 14 to 26, but those versions are not tested. If something goes wrong, please open an [issue](https://github.com/Seo650/FnCaps/issues) or use Report a Problem in FnCaps.
- Accessibility permission. FnCaps needs it to notice fn and Caps Lock presses. On macOS 27.3 or later, add FnCaps with + in System Settings > Privacy & Security > System & App Protection Override and choose Override System Protections.

## More

<a id="open-anyway"></a>

<details>
<summary><b>Open Anyway</b></summary>

If you installed with Homebrew, you can skip this section. If you downloaded the DMG directly, FnCaps is signed with its own certificate and is not notarized by Apple, so macOS asks for Open Anyway on first launch. After that, FnCaps opens normally.

1. Open FnCaps (or the DMG, if macOS blocks it). macOS says it cannot verify it. Click Done.
2. Open System Settings > Privacy & Security.
3. Under Security, click Open Anyway.
4. Enter your password or use Touch ID, then click Open.

The Open Anyway button appears only after a blocked launch and stays for about an hour. If it is gone, open FnCaps again. If you prefer the command line, this removes the block:

```sh
xattr -dr com.apple.quarantine /Applications/FnCaps.app
```

</details>

<details>
<summary><b>Updates</b></summary>

FnCaps checks for a new version once a day. To install it, open the FnCaps settings, go to About FnCaps and click Update. Nothing is installed until you click Update. Homebrew users update the same way.

Updates keep the Accessibility permission, because every release is signed with the same certificate.

</details>

<details>
<summary><b>What FnCaps sends</b></summary>

FnCaps does not record what you type. It connects to the internet in two cases.

- Update check: once a day FnCaps asks the GitHub API for the latest release. The request carries the app version and nothing else about you.
- Report a Problem: nothing is sent until you click Send. A report contains your message, your email if you enter one, the app and macOS versions, the Mac model, the keyboard type, your FnCaps settings, your input sources, the recent activity log, and a random installation number used only for the daily limit. It does not contain what you type, serial numbers or other device IDs. You can read everything before sending. Reports are stored in a private repository that only the developer can read.
- Report limits: five reports a day for each installation, and five a minute from one network address.

</details>

<details>
<summary><b>Known limitations</b></summary>

- Password fields: macOS keeps password fields in English, so FnCaps does not switch languages there, and holding Caps Lock does not turn on Caps Lock.
- Select the previous input source shortcut (Control+Space by default): temporarily reassigned while Caps Lock switching is active, including in excluded apps. It returns when FnCaps is turned off or quit, or when the Caps Lock list is emptied.
- Language indicator: when you press the keys quickly, the small indicator macOS shows next to the cursor can show a different language from the one in use. The menu bar shows the right one.
- English layout: FnCaps treats ABC and U.S. as English. ABC – AZERTY and ABC – QWERTZ count as French and German.
- Karabiner-Elements and gksdud: these apps change the same keys. A Karabiner rule that uses `caps_lock` takes the key before FnCaps sees it. FnCaps shows a warning while one of them is running.
- Not tested, expected to work: unplugging and reconnecting an external keyboard, macOS 14 to 26, and Macs other than an Apple silicon MacBook Air.

</details>

<details>
<summary><b>Recovery</b></summary>

If Caps Lock stops working:

- In FnCaps, choose Turn Off & Restore Keys from the menu bar icon, or click Restore Now in Settings > General. This turns off FnCaps and returns Caps Lock and the input source shortcut to how they were before FnCaps; turn FnCaps back on to use it again.
- If FnCaps is not running, for example after a crash, Caps Lock can stay remapped and do nothing. Clear the remap in Terminal, then open FnCaps again:

  ```sh
  hidutil property --set '{"UserKeyMapping":[]}'
  ```

- If you cloned this repository, the script clears the remap and also restores the input source shortcut:

  ```sh
  scripts/caps-recover.sh --restore
  ```

If Control+Space still does not switch input sources after you quit FnCaps, check System Settings > Keyboard > Keyboard Shortcuts > Input Sources > "Select the previous input source". Turn Off & Restore Keys puts it back to how it was before FnCaps.

</details>

<details>
<summary><b>Uninstall</b></summary>

Quit FnCaps first. Quitting returns Caps Lock and the input source shortcut to how they were. Then run:

```sh
brew uninstall --cask fncaps
```

Or move `FnCaps.app` from `/Applications` to the Trash. To remove the settings too, use `brew uninstall --zap --cask fncaps`.

</details>

<details>
<summary><b>Build from source</b></summary>

```sh
swift build
scripts/build-app.sh
```

`scripts/build-app.sh` creates `build/FnCaps.app`. It signs with the "FnCaps Dev Local" certificate when one exists and with an ad-hoc signature otherwise. With an ad-hoc signature, macOS asks for Accessibility permission again after every build. `scripts/make-local-identity.sh` creates the local certificate.

</details>

## Contributing

Issues and pull requests are welcome.

- **Report a problem:** open an [issue](https://github.com/Seo650/FnCaps/issues) or use Report a Problem in FnCaps Settings.
- **Fix a translation:** The app and this README are translated into ten languages. Most translations were not checked by native speakers, so translation fixes are especially welcome.
- **Star it:** a [GitHub star](https://github.com/Seo650/FnCaps) helps other people find FnCaps.

## Buy me a coffee

FnCaps is free. It would not exist without AI, and my AI subscriptions have long outspent my coffee habit. A coffee from you helps cover the bill.

<a href="https://buymeacoffee.com/seo650"><img src="docs/images/readme/btn-coffee.png" alt="Buy Me a Coffee" height="48"></a>

## License

MIT. See [LICENSE](LICENSE).
