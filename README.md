# FnCaps

English | [한국어](README.ko.md) | [日本語](README.ja.md) | [简体中文](README.zh-Hans.md) | [繁體中文](README.zh-Hant.md) | [Українська](README.uk.md) | [Русский](README.ru.md) | [Français](README.fr.md) | [Español](README.es.md) | [Deutsch](README.de.md)

FnCaps is a menu bar app for macOS for anyone who uses three or more input sources and finds switching between them slow.

<img src="docs/images/demo.gif" alt="Default macOS steps through Korean, ABC, and Japanese on fn alone, while FnCaps puts Korean and Japanese on fn and ABC on Caps Lock to reach each in one press, then shows the same with Ukrainian, Russian, and ABC" width="760">

It also works with four languages: split two per key for at most two presses, or assign a shortcut to one language to jump straight to it.

<img src="docs/images/demo-four.gif" alt="Four languages split across fn for Korean and Japanese and Caps Lock for ABC and Chinese Pinyin in up to two presses, then dragging Chinese to Option-C so fn, Caps Lock, and Option-C each reach their language in one press" width="760">

You can keep up to 6 input sources each on fn, on Caps Lock and in assigned shortcuts, for up to 18 in total.

```sh
brew install --cask Seo650/tap/fncaps
```

Or download `FnCaps-x.y.z.dmg` from [GitHub Releases](https://github.com/Seo650/FnCaps/releases/latest) (see [Install](#install) and [First launch](#first-launch) below).

macOS gives you one key that steps through every input source in turn. With three or more, you have to press it again and again until the language you want comes up, and if you go one past it, you have to go all the way around again.

FnCaps splits your input sources between two keys, fn (🌐) and Caps Lock.

- Each key has its own list and switches only within that list.
- You decide which language goes on which key. For example, Korean and Japanese on fn, and English on Caps Lock.
- One long list becomes two short ones. With the layouts FnCaps recommends, any language is one press away if you use three, and at most two if you use four, so your typing is not interrupted.
- With more languages, you can give an input source its own shortcut and go straight to it.
- Caps Lock switches with no delay. Hold it to turn Caps Lock on or off as usual.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/settings-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="docs/images/settings-light.png">
  <img alt="FnCaps Keys & Languages settings" src="docs/images/settings-light.png" width="760">
</picture>

> **First launch:** Installing with Homebrew does not show Open Anyway. If you download the DMG directly, macOS asks for Open Anyway on first launch because FnCaps is not notarized by Apple. Open System Settings > Privacy & Security and click Open Anyway. The steps are in [Open Anyway](#open-anyway).

> FnCaps is in early development until 1.0.

## Requirements

- macOS 14 Sonoma or later, Apple silicon or Intel. Tested on macOS 27. It should also work on macOS 14 to 26, but those versions are not tested. If something goes wrong, please open an [issue](https://github.com/Seo650/FnCaps/issues) or use Report a Problem in FnCaps.
- Accessibility permission. FnCaps needs it to notice fn and Caps Lock presses. On macOS 27.3 or later, add FnCaps with + in System Settings > Privacy & Security > System & App Protection Override and choose Override System Protections.

## Install

### Homebrew (recommended)

```sh
brew install --cask Seo650/tap/fncaps
```

If Homebrew asks whether you trust this cask, press `y`.

Installing with Homebrew removes the macOS quarantine attribute from `FnCaps.app`, so Open Anyway does not appear.

### GitHub Releases

1. Download the latest `FnCaps-x.y.z.dmg` from [Releases](https://github.com/Seo650/FnCaps/releases/latest).
2. Open it.
3. Drag `FnCaps.app` into the `Applications` folder.

## First launch

<a id="open-anyway"></a>

### Open Anyway

If you installed with Homebrew, you can skip this section. If you downloaded the DMG directly, FnCaps is signed with its own certificate and is not notarized by Apple, so macOS asks for Open Anyway on first launch. After that, FnCaps opens normally.

1. Open FnCaps (or the DMG, if macOS blocks it). macOS says it cannot verify it. Click Done.
2. Open System Settings > Privacy & Security.
3. Under Security, click Open Anyway.
4. Enter your password or use Touch ID, then click Open.

The Open Anyway button appears only after a blocked launch and stays for about an hour. If it is gone, open FnCaps again. If you prefer the command line, this removes the block:

```sh
xattr -dr com.apple.quarantine /Applications/FnCaps.app
```

### Setup

When FnCaps opens, it walks you through the Accessibility permission and the key layout. FnCaps needs the permission to notice fn and Caps Lock presses. You can change everything later in the FnCaps settings.

On macOS 27.3 or later, FnCaps does not appear in the list by itself. In System Settings > Privacy & Security > System & App Protection Override, click +, pick FnCaps under Recently Requested, then choose Override System Protections on the left (not Choose Apps). In the expanded sheet, click OK on each row, then Allow System & App Protection Override (password or Touch ID). On macOS 14 to 27.2, turn on FnCaps in the Accessibility list.

## Updates

FnCaps checks for a new version once a day. To install it, open the FnCaps settings, go to About FnCaps and click Update. Nothing is installed until you click Update. Homebrew users update the same way.

Updates keep the Accessibility permission, because every release is signed with the same certificate.

## What FnCaps sends

FnCaps does not record what you type. It connects to the internet in two cases.

- Update check: once a day FnCaps asks the GitHub API for the latest release. The request carries the app version and nothing else about you.
- Report a Problem: nothing is sent until you click Send. A report contains your message, your email if you enter one, the app and macOS versions, the Mac model, the keyboard type, your FnCaps settings, your input sources, the recent activity log, and a random installation number used only for the daily limit. It does not contain what you type, serial numbers or other device IDs. You can read everything before sending. Reports are stored in a private repository that only the developer can read.
- Report limits: five reports a day for each installation, and five a minute from one network address.

## Known limitations

- Password fields: macOS keeps password fields in English, so FnCaps does not switch languages there, and holding Caps Lock does not turn on Caps Lock.
- Control+Space: does not switch input sources while FnCaps is on. It works again when FnCaps is turned off or quit.
- Language indicator: when you press the keys quickly, the small indicator macOS shows next to the cursor can show a different language from the one in use. The menu bar shows the right one.
- English layout: FnCaps treats ABC and U.S. as English. ABC – AZERTY and ABC – QWERTZ count as French and German.
- Karabiner-Elements and gksdud: these apps change the same keys. A Karabiner rule that uses `caps_lock` takes the key before FnCaps sees it. FnCaps shows a warning while one of them is running.
- Not tested, expected to work: unplugging and reconnecting an external keyboard, macOS 14 to 26, and Macs other than an Apple silicon MacBook Air.

## Recovery

If Caps Lock stops working:

- In FnCaps, choose Restore Keys from the menu bar icon, or click Restore Now in Settings > General. This returns Caps Lock and the input source shortcut to how they were before FnCaps.
- If FnCaps is not running, for example after a crash, Caps Lock can stay remapped and do nothing. Clear the remap in Terminal, then open FnCaps again:

  ```sh
  hidutil property --set '{"UserKeyMapping":[]}'
  ```

- If you cloned this repository, the script clears the remap and also restores the input source shortcut:

  ```sh
  scripts/caps-recover.sh --restore
  ```

If Control+Space still does not switch input sources after you quit FnCaps, check System Settings > Keyboard > Keyboard Shortcuts > Input Sources > "Select the previous input source". Restore Keys puts it back to how it was before FnCaps.

## Uninstall

Quit FnCaps first. Quitting returns Caps Lock and the input source shortcut to how they were. Then run:

```sh
brew uninstall --cask fncaps
```

Or move `FnCaps.app` from `/Applications` to the Trash. To remove the settings too, use `brew uninstall --zap --cask fncaps`.

## Build from source

```sh
swift build
scripts/build-app.sh
```

`scripts/build-app.sh` creates `build/FnCaps.app`. It signs with the "FnCaps Dev Local" certificate when one exists and with an ad-hoc signature otherwise. With an ad-hoc signature, macOS asks for Accessibility permission again after every build. `scripts/make-local-identity.sh` creates the local certificate.

## Contributing

Issues and pull requests are welcome. The app and this README are translated into ten languages. Most translations were not checked by native speakers, so translation fixes are especially welcome.

## License

MIT. See [LICENSE](LICENSE).
