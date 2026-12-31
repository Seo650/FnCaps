<div align="center">

<img src="docs/images/readme/icon.png" alt="FnCaps" width="128">

# FnCaps

**用 fn 和 Caps Lock 两个按键切换语言的 Mac 菜单栏应用**

面向使用三种或更多输入法的用户。免费开源，支持 macOS 14 或更高版本。

<a href="https://github.com/Seo650/FnCaps/releases/latest"><img src="docs/images/readme/btn-download.png" alt="下载 Mac 版" height="48"></a>&nbsp;&nbsp;<a href="#homebrew"><img src="docs/images/readme/btn-brew.png" alt="Homebrew" height="48"></a>

[English](README.md) | [한국어](README.ko.md) | [日本語](README.ja.md) | 简体中文 | [繁體中文](README.zh-Hant.md) | [Українська](README.uk.md) | [Русский](README.ru.md) | [Français](README.fr.md) | [Español](README.es.md) | [Deutsch](README.de.md)

</div>

FnCaps 把输入法分到 fn（🌐）和 Caps Lock 两个按键上。

<img src="docs/images/readme/hero.png" alt="MacBook 键盘示意图，Caps Lock 上放 ABC，fn 上放韩文和日文" width="100%">

## macOS 默认方式为何不便

- Caps Lock 已能切到的英文，在 fn 上又出现一次。
- fn 按最近使用的顺序切换，从同一种语言按下，每次切到的语言却不一样。
- 一旦多按一次，就得再绕一整圈。

<img src="docs/images/demo-macos.gif" alt="在 macOS 默认方式下使用四种语言：ABC 同时在 Caps Lock 和 fn 上；从韩文按一次 fn，先是切到日文，之后却切到中文；错过韩文一次，还要再按三次才能回来" width="100%">

## 三种语言，始终按一次

哪种语言放在哪个按键上由您决定：fn 放两种、Caps Lock 放一种可以，反过来也可以。无论哪种方式，切到另外两种语言都只需按一次，设定好的顺序也不会变。

<img src="docs/images/demo.gif" alt="FnCaps 先在 fn 上放韩文和日文、在 Caps Lock 上放 ABC，再改为 Caps Lock 放 ABC 和韩文、fn 放日文，两种布局下每种语言都只按一次即可切到" width="100%">

## 四种语言，最多按两次

两个按键各放两种，切到任何语言最多按两次。给常用语言设置喜欢的快捷键，就能直接切到该语言（下图以 ⌥C 为例）。

<img src="docs/images/demo-four.gif" alt="fn 放韩文和日文、Caps Lock 放 ABC 和中文拼音最多按两次切换，随后将中文拖到指定快捷键 ⌥C，用 fn、Caps Lock 和 ⌥C 各按一次切到四种语言" width="100%">

## 最多 18 个输入法

fn、Caps Lock 和指定快捷键各自最多可放 6 个输入法。指定快捷键由 ⌃ ⌥ ⇧ ⌘ 中的至少一个与其他按键组合而成，可自行设定。

<img src="docs/images/readme/slots.png" alt="Caps Lock、fn 和指定快捷键（⌃ ⌥ ⇧ ⌘ 组合）各自放置六个输入法的示意图" width="100%">

## 拖动即可排布

在设置中拖动语言就能调整所在按键和切换顺序。应用也会给出推荐的布局。

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/readme/settings-dark.png">
  <img src="docs/images/readme/settings-light.png" alt="FnCaps「按键与语言」设置界面" width="100%">
</picture>

## 按键原有功能不变

<table>
  <tr>
    <td width="33%" align="center" valign="top"><img src="docs/images/readme/tile-hold.png" alt="绿灯亮起的 Caps Lock 键" width="100%"><br><b>按住以切换 Caps Lock</b><br>按住该键即可像往常一样打开或关闭 Caps Lock。</td>
    <td width="33%" align="center" valign="top"><img src="docs/images/readme/tile-fkeys.png" alt="fn 键与 F5 键" width="100%"><br><b>fn 组合键照常可用</b><br>fn+F1 到 F12 按原有方式工作。</td>
    <td width="33%" align="center" valign="top"><img src="docs/images/readme/tile-private.png" alt="带挂锁图标的按键" width="100%"><br><b>不记录输入内容</b><br>全部源代码均已公开。</td>
  </tr>
</table>

## 安装

<a id="homebrew"></a>

### Homebrew

```sh
brew install --cask Seo650/tap/fncaps
```

如果 Homebrew 询问是否信任此 cask，请按 `y`。

通过 Homebrew 安装会移除 `FnCaps.app` 的 macOS 隔离（quarantine）属性，因此不会出现「仍要打开」提示。

### GitHub Releases

1. 从 [Releases](https://github.com/Seo650/FnCaps/releases/latest) 下载最新的 `FnCaps-x.y.z.dmg`。
2. 打开。
3. 把 `FnCaps.app` 拖到 `Applications` 文件夹。

> **首次启动：** 通过 Homebrew 安装不会出现「仍要打开」提示。如果直接下载 DMG，由于 FnCaps 未经 Apple 公证，首次打开时 macOS 会要求点按「仍要打开」。打开「系统设置」>「隐私与安全」，点按「仍要打开」。具体步骤见[仍要打开](#open-anyway)。

> FnCaps 在 1.0 之前处于早期开发阶段。

## 首次启动

FnCaps 打开后会引导你完成无障碍权限和按键布局的设置。FnCaps 需要该权限来识别 fn 和 Caps Lock 的按下。之后你可以在 FnCaps 设置中更改所有内容。

macOS 27.3 或更高版本中，FnCaps 不会自动出现在列表中。请在系统设置 > 隐私与安全 > 系统与App保护覆盖中点按 +，在「最近请求」中选择 FnCaps，然后选择左侧的「覆盖系统保护」（不是「选取App」）。在展开的列表中逐行点按「好」，再点按「允许系统与App保护覆盖」（密码或 触控 ID）。macOS 14 到 27.2 中，请在无障碍（或辅助功能）列表中打开 FnCaps。

## 系统要求

- macOS 14 Sonoma 或更高版本，Apple silicon 或 Intel。已在 macOS 27 上测试。macOS 14 到 26 应该也能正常使用，但尚未测试。如果遇到问题，请提交 [Issue](https://github.com/Seo650/FnCaps/issues)，或使用 FnCaps 中的「报告问题」告诉我们。
- 无障碍权限。FnCaps 需要它来识别 fn 和 Caps Lock 的按下。macOS 27.3 或更高版本中，请在系统设置 > 隐私与安全 > 系统与App保护覆盖中点按 + 添加 FnCaps，然后选择「覆盖系统保护」。

## 了解更多

<a id="open-anyway"></a>

<details>
<summary><b>仍要打开</b></summary>

如果通过 Homebrew 安装，可以跳过本节。如果直接下载 DMG，FnCaps 使用自己的证书签名且未经 Apple 公证，因此首次打开时 macOS 会要求点按「仍要打开」。之后不会再次提示。

1. 打开 FnCaps（如果打开 DMG 时被拦截，步骤相同）。macOS 提示无法验证。点按「完成」。
2. 打开「系统设置」>「隐私与安全」。
3. 在「安全性」下，点按「仍要打开」。
4. 输入密码或使用 触控 ID，然后点按「打开」。

「仍要打开」按钮只在启动被拦截后出现，大约保留一小时。如果它不见了，请再次打开 FnCaps。如果你更喜欢命令行，下面的命令可以解除拦截：

```sh
xattr -dr com.apple.quarantine /Applications/FnCaps.app
```

</details>

<details>
<summary><b>更新</b></summary>

FnCaps 每天检查一次新版本。要安装新版本，请打开 FnCaps 设置，进入「关于FnCaps」，点按「更新」。在你点按「更新」之前不会安装任何内容。Homebrew 用户也用同样的方式更新。

更新会保留无障碍权限，因为每个版本都用同一证书签名。

</details>

<details>
<summary><b>FnCaps 发送的内容</b></summary>

FnCaps 不会记录你输入的内容。它只在两种情况下连接互联网。

- 更新检查：FnCaps 每天向 GitHub API 请求一次最新版本。该请求只包含应用版本，不包含关于你的其他信息。
- 报告问题：在你点按「发送」之前，不会发送任何内容。报告包含你的消息、你填写的电子邮件（如有）、应用和 macOS 版本、Mac 机型、键盘类型、你的 FnCaps 设置、你的输入法、最近的活动日志，以及仅用于每日限额的随机安装编号。报告不包含你输入的内容、序列号或其他设备 ID。发送前你可以阅读全部内容。报告存放在只有开发者可以读取的私有仓库中。
- 报告限制：每个安装每天五次，同一网络地址每分钟五次。

</details>

<details>
<summary><b>已知限制</b></summary>

- 密码栏：macOS 会让密码栏保持英文，因此 FnCaps 不会在那里切换语言，按住 Caps Lock 也不会打开 Caps Lock。
- Control+Space：在 FnCaps 开启时不切换输入法。关闭或退出 FnCaps 后它会恢复工作。
- 语言指示器：快速按键时，macOS 在光标旁显示的小指示器可能与正在使用的语言不同。菜单栏显示的才是正确的。
- 英文布局：FnCaps 把 ABC 和 U.S. 视为英文。ABC – AZERTY 和 ABC – QWERTZ 分别视为法文和德文。
- Karabiner-Elements 和 gksdud：这些应用会更改相同的按键。使用 `caps_lock` 的 Karabiner 规则会在 FnCaps 看到按键之前将其取走。在其中一个应用运行时，FnCaps 会显示警告。
- 未测试，预计可用：拔出并重新连接外接键盘、macOS 14 到 26，以及 Apple silicon MacBook Air 以外的 Mac。

</details>

<details>
<summary><b>恢复</b></summary>

如果 Caps Lock 停止工作：

- 在 FnCaps 中，从菜单栏图标选择「恢复按键」，或者在「设置」>「通用」中点按「立即恢复」。这会把 Caps Lock 和输入法快捷键恢复到 FnCaps 之前的状态。
- 如果 FnCaps 没有运行，例如崩溃之后，Caps Lock 可能仍处于重新映射状态而什么都不做。在「终端」中清除映射，然后再次打开 FnCaps：

  ```sh
  hidutil property --set '{"UserKeyMapping":[]}'
  ```

- 如果你克隆了这个仓库，脚本会清除映射，并同时恢复输入法快捷键：

  ```sh
  scripts/caps-recover.sh --restore
  ```

如果你退出 FnCaps 后 Control+Space 仍不切换输入法，请检查「系统设置」>「键盘」>「键盘快捷键」>「输入法」>「选择上一个输入法」。「恢复按键」会把它恢复到 FnCaps 之前的状态。

</details>

<details>
<summary><b>卸载</b></summary>

请先退出 FnCaps。退出会把 Caps Lock 和输入法快捷键恢复到原来的状态。然后运行：

```sh
brew uninstall --cask fncaps
```

或者把 `FnCaps.app` 从 `/Applications` 移到「废纸篓」。如果要连同设置一起删除，请使用 `brew uninstall --zap --cask fncaps`。

</details>

<details>
<summary><b>从源码构建</b></summary>

```sh
swift build
scripts/build-app.sh
```

`scripts/build-app.sh` 会生成 `build/FnCaps.app`。如果存在「FnCaps Dev Local」证书，它会用该证书签名，否则使用 ad-hoc 签名。使用 ad-hoc 签名时，每次构建后 macOS 都会再次要求无障碍权限。`scripts/make-local-identity.sh` 会创建本地证书。

</details>

## 参与贡献

欢迎提交问题和拉取请求。

- **报告问题：** 提交 [Issue](https://github.com/Seo650/FnCaps/issues)，或使用 FnCaps 设置中的「报告问题」。
- **修正翻译：** 应用和本 README 已翻译成十种语言。大多数翻译没有经过母语者检查，因此特别欢迎修正翻译。
- **点亮星标：** [GitHub 星标](https://github.com/Seo650/FnCaps)能让更多人找到 FnCaps。

## 请我喝杯咖啡

FnCaps 免费提供。没有 AI 就做不出这个应用，而 AI 订阅费早就超过咖啡开销了。一杯咖啡就能帮着分担一点账单。

<a href="https://buymeacoffee.com/seo650"><img src="docs/images/readme/btn-coffee.png" alt="Buy Me a Coffee" height="48"></a>

## 许可证

MIT。参见 [LICENSE](LICENSE)。
