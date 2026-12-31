# FnCaps

[English](README.md) | [한국어](README.ko.md) | [日本語](README.ja.md) | 简体中文 | [繁體中文](README.zh-Hant.md) | [Українська](README.uk.md) | [Русский](README.ru.md) | [Français](README.fr.md) | [Español](README.es.md) | [Deutsch](README.de.md)

FnCaps 是一款 macOS 菜单栏应用，适合使用三种或更多输入法，并且觉得在它们之间切换很慢的人。

<img src="docs/images/demo.gif" alt="macOS 默认按两次 fn 依次切换韩文、ABC 和日文，而 FnCaps 用 fn 和 Caps Lock 一次切到任意一种，并演示乌克兰语、俄语和 ABC 的同样效果" width="760">

四种语言同样适用。两个按键各放两种时最多按两次，给其中一种指定快捷键即可直接切到该语言。

<img src="docs/images/demo-four.gif" alt="fn 放韩文和日文、Caps Lock 放 ABC 和中文拼音最多按两次切换，随后将中文拖到指定快捷键 ⌥C，用 fn、Caps Lock 和 ⌥C 各按一次切到四种语言" width="760">

fn、Caps Lock 和指定快捷键各自最多可放 6 个输入法，总共 18 个。

```sh
brew install --cask Seo650/tap/fncaps
```

也可以从 [GitHub Releases](https://github.com/Seo650/FnCaps/releases/latest) 下载 `FnCaps-x.y.z.dmg`（详见下方[安装](#安装)和[首次启动](#首次启动)）。

macOS 只提供一个按键，依次轮换所有输入法。当输入法有三种或更多时，你得反复按，直到想要的语言出现；一旦按过头，就得再转一整圈。

FnCaps 把输入法分到两个按键上：fn（🌐）和 Caps Lock。

- 每个按键都有自己的列表，只在该列表内切换。
- 语言放在哪个按键上由你决定。例如，把韩文和日文放在 fn 上，把英文放在 Caps Lock 上。
- 一个长列表变成两个短列表。按照 FnCaps 推荐的布局，用三种语言时按一次，用四种时最多按两次，就能切到想要的语言，你的输入不会被打断。
- 语言更多时，你可以给某个输入法指定单独的快捷键，直接切过去。
- Caps Lock 切换没有延迟。按住它则像往常一样打开或关闭 Caps Lock。

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/settings-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="docs/images/settings-light.png">
  <img alt="FnCaps「按键与语言」设置界面" src="docs/images/settings-light.png" width="760">
</picture>

> **首次启动：** 通过 Homebrew 安装不会出现「仍要打开」提示。如果直接下载 DMG，由于 FnCaps 未经 Apple 公证，首次打开时 macOS 会要求点按「仍要打开」。打开「系统设置」>「隐私与安全」，点按「仍要打开」。具体步骤见[仍要打开](#open-anyway)。

> FnCaps 在 1.0 之前处于早期开发阶段。

## 系统要求

- macOS 14 Sonoma 或更高版本，Apple silicon 或 Intel。已在 macOS 27 上测试。macOS 14 到 26 应该也能正常使用，但尚未测试。如果遇到问题，请提交 [Issue](https://github.com/Seo650/FnCaps/issues)，或使用 FnCaps 中的「报告问题」告诉我们。
- 无障碍权限。FnCaps 需要它来识别 fn 和 Caps Lock 的按下。macOS 27.3 或更高版本中，请在系统设置 > 隐私与安全 > 系统与App保护覆盖中点按 + 添加 FnCaps，然后选择「覆盖系统保护」。

## 安装

### Homebrew（推荐）

```sh
brew install --cask Seo650/tap/fncaps
```

如果 Homebrew 询问是否信任此 cask，请按 `y`。

通过 Homebrew 安装会移除 `FnCaps.app` 的 macOS 隔离（quarantine）属性，因此不会出现「仍要打开」提示。

### GitHub Releases

1. 从 [Releases](https://github.com/Seo650/FnCaps/releases/latest) 下载最新的 `FnCaps-x.y.z.dmg`。
2. 打开。
3. 把 `FnCaps.app` 拖到 `Applications` 文件夹。

## 首次启动

<a id="open-anyway"></a>

### 仍要打开

如果通过 Homebrew 安装，可以跳过本节。如果直接下载 DMG，FnCaps 使用自己的证书签名且未经 Apple 公证，因此首次打开时 macOS 会要求点按「仍要打开」。之后不会再次提示。

1. 打开 FnCaps（如果打开 DMG 时被拦截，步骤相同）。macOS 提示无法验证。点按「完成」。
2. 打开「系统设置」>「隐私与安全」。
3. 在「安全性」下，点按「仍要打开」。
4. 输入密码或使用 触控 ID，然后点按「打开」。

「仍要打开」按钮只在启动被拦截后出现，大约保留一小时。如果它不见了，请再次打开 FnCaps。如果你更喜欢命令行，下面的命令可以解除拦截：

```sh
xattr -dr com.apple.quarantine /Applications/FnCaps.app
```

### 设置

FnCaps 打开后会引导你完成无障碍权限和按键布局的设置。FnCaps 需要该权限来识别 fn 和 Caps Lock 的按下。之后你可以在 FnCaps 设置中更改所有内容。

macOS 27.3 或更高版本中，FnCaps 不会自动出现在列表中。请在系统设置 > 隐私与安全 > 系统与App保护覆盖中点按 +，在「最近请求」中选择 FnCaps，然后选择左侧的「覆盖系统保护」（不是「选取App」）。在展开的列表中逐行点按「好」，再点按「允许系统与App保护覆盖」（密码或 触控 ID）。macOS 14 到 27.2 中，请在无障碍（或辅助功能）列表中打开 FnCaps。

## 更新

FnCaps 每天检查一次新版本。要安装新版本，请打开 FnCaps 设置，进入「关于FnCaps」，点按「更新」。在你点按「更新」之前不会安装任何内容。Homebrew 用户也用同样的方式更新。

更新会保留无障碍权限，因为每个版本都用同一证书签名。

## FnCaps 发送的内容

FnCaps 不会记录你输入的内容。它只在两种情况下连接互联网。

- 更新检查：FnCaps 每天向 GitHub API 请求一次最新版本。该请求只包含应用版本，不包含关于你的其他信息。
- 报告问题：在你点按「发送」之前，不会发送任何内容。报告包含你的消息、你填写的电子邮件（如有）、应用和 macOS 版本、Mac 机型、键盘类型、你的 FnCaps 设置、你的输入法、最近的活动日志，以及仅用于每日限额的随机安装编号。报告不包含你输入的内容、序列号或其他设备 ID。发送前你可以阅读全部内容。报告存放在只有开发者可以读取的私有仓库中。
- 报告限制：每个安装每天五次，同一网络地址每分钟五次。

## 已知限制

- 密码栏：macOS 会让密码栏保持英文，因此 FnCaps 不会在那里切换语言，按住 Caps Lock 也不会打开 Caps Lock。
- Control+Space：在 FnCaps 开启时不切换输入法。关闭或退出 FnCaps 后它会恢复工作。
- 语言指示器：快速按键时，macOS 在光标旁显示的小指示器可能与正在使用的语言不同。菜单栏显示的才是正确的。
- 英文布局：FnCaps 把 ABC 和 U.S. 视为英文。ABC – AZERTY 和 ABC – QWERTZ 分别视为法文和德文。
- Karabiner-Elements 和 gksdud：这些应用会更改相同的按键。使用 `caps_lock` 的 Karabiner 规则会在 FnCaps 看到按键之前将其取走。在其中一个应用运行时，FnCaps 会显示警告。
- 未测试，预计可用：拔出并重新连接外接键盘、macOS 14 到 26，以及 Apple silicon MacBook Air 以外的 Mac。

## 恢复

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

## 卸载

请先退出 FnCaps。退出会把 Caps Lock 和输入法快捷键恢复到原来的状态。然后运行：

```sh
brew uninstall --cask fncaps
```

或者把 `FnCaps.app` 从 `/Applications` 移到「废纸篓」。如果要连同设置一起删除，请使用 `brew uninstall --zap --cask fncaps`。

## 从源码构建

```sh
swift build
scripts/build-app.sh
```

`scripts/build-app.sh` 会生成 `build/FnCaps.app`。如果存在「FnCaps Dev Local」证书，它会用该证书签名，否则使用 ad-hoc 签名。使用 ad-hoc 签名时，每次构建后 macOS 都会再次要求无障碍权限。`scripts/make-local-identity.sh` 会创建本地证书。

## 参与贡献

欢迎提交问题和拉取请求。应用和本 README 已翻译成十种语言。大多数翻译没有经过母语者检查，因此特别欢迎修正翻译。

## 许可证

MIT。参见 [LICENSE](LICENSE)。
