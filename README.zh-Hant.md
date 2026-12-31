<div align="center">

<img src="docs/images/readme/icon.png" alt="FnCaps" width="128">

# FnCaps

**用 fn 與 Caps Lock 兩個按鍵切換語言的 Mac 選單列應用程式**

專為使用三種以上輸入方式的使用者打造。免費開源，支援 macOS 14 或後續版本。

<a href="https://github.com/Seo650/FnCaps/releases/latest"><img src="docs/images/readme/btn-download.png" alt="下載 Mac 版" height="48"></a>&nbsp;&nbsp;<a href="#homebrew"><img src="docs/images/readme/btn-brew.png" alt="Homebrew" height="48"></a>

[English](README.md) | [한국어](README.ko.md) | [日本語](README.ja.md) | [简体中文](README.zh-Hans.md) | 繁體中文 | [Українська](README.uk.md) | [Русский](README.ru.md) | [Français](README.fr.md) | [Español](README.es.md) | [Deutsch](README.de.md)

</div>

FnCaps 將輸入方式分到 fn（🌐）與 Caps Lock 兩個按鍵上。

<img src="docs/images/readme/hero.png" alt="MacBook 鍵盤示意圖，Caps Lock 放 ABC，fn 放韓文與日文" width="100%">

## macOS 預設方式為何不便

- Caps Lock 已能切到的英文，在 fn 上又出現一次。
- fn 依最近使用的順序切換，從同一種語言按下，每次切到的語言卻不一樣。
- 一旦多按一次，就得再繞一整圈。

<img src="docs/images/demo-macos.gif" alt="在 macOS 預設方式下使用四種語言：ABC 同時在 Caps Lock 與 fn 上；從韓文按一次 fn，先是切到日文，之後卻切到中文；錯過韓文一次，還要再按三次才能回來" width="100%">

## 三種語言，始終按一次

哪種語言放在哪個按鍵上由您決定：fn 放兩種、Caps Lock 放一種可以，反過來也可以。無論哪種方式，切到另外兩種語言都只要按一次，設定好的順序也不會變。

<img src="docs/images/demo.gif" alt="FnCaps 先在 fn 上放韓文與日文、在 Caps Lock 上放 ABC，再改為 Caps Lock 放 ABC 與韓文、fn 放日文，兩種配置下每種語言都只按一次即可切到" width="100%">

## 四種語言，最多按兩次

兩個按鍵各放兩種，切到任何語言最多按兩次。為常用的語言設定喜歡的快速鍵，就能直接切過去（下方以 ⌥C 為例）。

<img src="docs/images/demo-four.gif" alt="fn 放韓文和日文、Caps Lock 放 ABC 和中文拼音最多按兩次切換，接著將中文拖到指定快速鍵 ⌥C，用 fn、Caps Lock 與 ⌥C 各按一次切到四種語言" width="100%">

## 最多 18 種輸入方式

fn、Caps Lock 與指定快速鍵各自最多可放 6 種輸入方式。指定快速鍵由 ⌃ ⌥ ⇧ ⌘ 中至少一個加上其他按鍵組合，可自行設定。

<img src="docs/images/readme/slots.png" alt="Caps Lock、fn 與指定快速鍵（⌃ ⌥ ⇧ ⌘ 組合）各自放置六種輸入方式的示意圖" width="100%">

## 拖曳即可配置

在設定中拖曳語言即可決定所屬按鍵與順序。應用程式也會提供建議的配置。

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/readme/settings-dark.png">
  <img src="docs/images/readme/settings-light.png" alt="FnCaps「按鍵與語言」設定畫面" width="100%">
</picture>

## 按鍵原有功能不變

<table>
  <tr>
    <td width="33%" align="center" valign="top"><img src="docs/images/readme/tile-hold.png" alt="綠燈亮起的 Caps Lock 鍵" width="100%"><br><b>按住以切換 Caps Lock</b><br>按住該鍵即可照常開啟或關閉 Caps Lock。</td>
    <td width="33%" align="center" valign="top"><img src="docs/images/readme/tile-fkeys.png" alt="fn 鍵與 F5 鍵" width="100%"><br><b>fn 組合鍵照常運作</b><br>fn+F1 到 F12 維持原本功能。</td>
    <td width="33%" align="center" valign="top"><img src="docs/images/readme/tile-private.png" alt="帶有鎖頭圖示的按鍵" width="100%"><br><b>不記錄輸入內容</b><br>所有原始碼皆已公開。</td>
  </tr>
</table>

## 安裝

<a id="homebrew"></a>

### Homebrew

```sh
brew install --cask Seo650/tap/fncaps
```

如果 Homebrew 詢問是否信任此 cask，請按 `y`。

透過 Homebrew 安裝會移除 `FnCaps.app` 的 macOS 隔離（quarantine）屬性，因此不會出現「強制打開」提示。

### GitHub Releases

1. 從 [Releases](https://github.com/Seo650/FnCaps/releases/latest) 下載最新的 `FnCaps-x.y.z.dmg`。
2. 打開。
3. 將 `FnCaps.app` 拖到 `Applications` 資料夾。

> **首次啟動：** 透過 Homebrew 安裝不會出現「強制打開」提示。如果直接下載 DMG，由於 FnCaps 未經 Apple 公證，首次打開時 macOS 會要求按「強制打開」。打開系統設定 > 隱私權與安全性，然後按「強制打開」。步驟見[強制打開](#open-anyway)。

> FnCaps 在 1.0 之前仍在早期開發階段。

## 首次啟動

FnCaps 開啟後，會引導你完成輔助使用權限與按鍵配置。FnCaps 需要此權限才能偵測 fn 和 Caps Lock 的按下動作。之後可以在 FnCaps 設定中變更所有項目。

macOS 27.3 或後續版本中，FnCaps 不會自動出現在列表中。請在系統設定 > 隱私權與安全性 > 覆蓋系統與App防護中按一下 +，在「最近要求」中選擇 FnCaps，然後選擇左側的「覆蓋系統防護」（不是「選擇App」）。在展開的列表中逐列按一下「好」，再按一下「允許覆蓋系統與App防護」（密碼或 Touch ID）。macOS 14 到 27.2 中，請在輔助使用列表中開啟 FnCaps。

## 系統需求

- macOS 14 Sonoma 或後續版本，Apple silicon 或 Intel。已在 macOS 27 上測試。macOS 14 到 26 應該也能正常使用，但尚未測試。如果遇到問題，請建立 [Issue](https://github.com/Seo650/FnCaps/issues)，或使用 FnCaps 的「回報問題」告訴我們。
- 輔助使用權限。FnCaps 需要此權限才能偵測 fn 和 Caps Lock 的按下動作。macOS 27.3 或後續版本中，請在系統設定 > 隱私權與安全性 > 覆蓋系統與App防護中按一下 + 加入 FnCaps，然後選擇「覆蓋系統防護」。

## 了解更多

<a id="open-anyway"></a>

<details>
<summary><b>強制打開</b></summary>

如果透過 Homebrew 安裝，可以跳過本節。如果直接下載 DMG，FnCaps 以自有憑證簽署且未經 Apple 公證，因此首次打開時 macOS 會要求按「強制打開」。之後不會再次提示。

1. 打開 FnCaps（如果打開 DMG 時被阻擋，步驟相同）。macOS 表示無法驗證。按「完成」。
2. 打開系統設定 > 隱私權與安全性。
3. 在「安全性」下方，按「強制打開」。
4. 輸入密碼或使用 Touch ID，然後按「打開」。

「強制打開」按鈕只在啟動被阻擋後出現，並保留約一小時。如果按鈕已消失，請再次打開 FnCaps。若偏好命令列，下列指令可解除阻擋：

```sh
xattr -dr com.apple.quarantine /Applications/FnCaps.app
```

</details>

<details>
<summary><b>更新</b></summary>

FnCaps 每天檢查一次新版本。如要安裝，打開 FnCaps 設定，前往「關於FnCaps」並按「更新」。在你按下「更新」之前，不會安裝任何內容。Homebrew 使用者也用相同方式更新。

更新會保留輔助使用權限，因為每個版本都以相同憑證簽署。

</details>

<details>
<summary><b>FnCaps 傳送的資料</b></summary>

FnCaps 不會記錄你輸入的內容。它只在兩種情況下連上網際網路。

- 更新檢查：FnCaps 每天向 GitHub API 查詢最新版本一次。請求只包含應用程式版本，不包含其他關於你的資訊。
- 回報問題：在你按下「傳送」之前，不會送出任何內容。回報內容包含你的訊息、你填寫的電子郵件（如有）、應用程式與 macOS 版本、Mac 機型、鍵盤類型、你的 FnCaps 設定、你的輸入方式、最近的活動記錄，以及只用於每日上限的隨機安裝編號。內容不包含你輸入的文字、序號或其他裝置 ID。你可以在傳送前查看全部內容。回報會存放在只有開發者能讀取的私人儲存庫中。
- 回報限制：每個安裝每天五次，同一網路位址每分鐘五次。

</details>

<details>
<summary><b>已知限制</b></summary>

- 密碼欄位：macOS 讓密碼欄位保持英文，因此 FnCaps 不會在其中切換語言，按住 Caps Lock 也不會開啟 Caps Lock。
- Control+Space：FnCaps 開啟時不會切換輸入方式。關閉或結束 FnCaps 後會恢復正常。
- 語言指示器：快速按下按鍵時，macOS 在游標旁顯示的小指示器可能與實際使用的語言不同。選單列顯示的才是正確的。
- 英文配置：FnCaps 將 ABC 和 U.S. 視為英文。ABC – AZERTY 和 ABC – QWERTZ 分別計為法文和德文。
- Karabiner-Elements 和 gksdud：這些應用程式會變更相同的按鍵。使用 `caps_lock` 的 Karabiner 規則會在 FnCaps 看到按鍵之前先取走它。其中一個應用程式執行時，FnCaps 會顯示警告。
- 未測試但預期可用：拔除並重新接上外接鍵盤、macOS 14 到 26，以及 Apple silicon MacBook Air 以外的 Mac。

</details>

<details>
<summary><b>復原</b></summary>

如果 Caps Lock 無法使用：

- 在 FnCaps 中，從選單列圖示選擇「還原按鍵」，或在「設定 > 一般」中按「立即還原」。這會將 Caps Lock 與輸入方式快速鍵還原成 FnCaps 之前的狀態。
- 如果 FnCaps 未執行，例如當機之後，Caps Lock 可能仍維持重新對應而沒有作用。在終端機中清除重新對應，然後再次打開 FnCaps：

  ```sh
  hidutil property --set '{"UserKeyMapping":[]}'
  ```

- 如果你複製了此儲存庫，此腳本會清除重新對應，並還原輸入方式快速鍵：

  ```sh
  scripts/caps-recover.sh --restore
  ```

結束 FnCaps 後，如果 Control+Space 仍無法切換輸入方式，請檢查系統設定 > 鍵盤 > 鍵盤快速鍵 > 輸入方式 >「選擇上一個輸入方式」。「還原按鍵」會將其還原成 FnCaps 之前的狀態。

</details>

<details>
<summary><b>解除安裝</b></summary>

請先結束 FnCaps。結束時會將 Caps Lock 與輸入方式快速鍵還原成原本的狀態。然後執行：

```sh
brew uninstall --cask fncaps
```

或將 `FnCaps.app` 從 `/Applications` 移到垃圾桶。如要一併移除設定，請使用 `brew uninstall --zap --cask fncaps`。

</details>

<details>
<summary><b>從原始碼建置</b></summary>

```sh
swift build
scripts/build-app.sh
```

`scripts/build-app.sh` 會建立 `build/FnCaps.app`。若有「FnCaps Dev Local」憑證，會使用該憑證簽署，否則使用臨時簽章。使用臨時簽章時，macOS 會在每次建置後再次要求輔助使用權限。`scripts/make-local-identity.sh` 會建立本機憑證。

</details>

## 參與貢獻

歡迎提出問題與提取要求。

- **回報問題：** 開啟 [Issue](https://github.com/Seo650/FnCaps/issues)，或使用 FnCaps 設定中的「回報問題」。
- **修正翻譯：** 應用程式與本 README 已翻譯成十種語言。大多數翻譯未經母語人士校對，因此特別歡迎翻譯修正。
- **加上星號：** [GitHub 星號](https://github.com/Seo650/FnCaps)能幫助更多人找到 FnCaps。

## 請我喝杯咖啡

FnCaps 完全免費。沒有 AI 就做不出這款應用程式，而 AI 訂閱費早就超過咖啡花費了。一杯咖啡就能幫忙分攤一些帳單。

<a href="https://buymeacoffee.com/seo650"><img src="docs/images/readme/btn-coffee.png" alt="Buy Me a Coffee" height="48"></a>

## 授權條款

MIT。請參閱 [LICENSE](LICENSE)。
