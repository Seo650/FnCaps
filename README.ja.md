<div align="center">

<img src="docs/images/readme/icon.png" alt="FnCaps" width="128">

# FnCaps

**fnとCaps Lockの2つのキーで言語を切り替えるMacメニューバーアプリ**

入力ソースを3つ以上使う人のためのアプリです。無料のオープンソース、macOS 14以降対応。

<a href="https://github.com/Seo650/FnCaps/releases/latest"><img src="docs/images/readme/btn-download.png" alt="Mac用にダウンロード" height="48"></a>&nbsp;&nbsp;<a href="#homebrew"><img src="docs/images/readme/btn-brew.png" alt="Homebrew" height="48"></a>

[English](README.md) | [한국어](README.ko.md) | 日本語 | [简体中文](README.zh-Hans.md) | [繁體中文](README.zh-Hant.md) | [Українська](README.uk.md) | [Русский](README.ru.md) | [Français](README.fr.md) | [Español](README.es.md) | [Deutsch](README.de.md)

</div>

FnCapsは入力ソースをfn(🌐)とCaps Lockの2つのキーに分けます。

<img src="docs/images/readme/hero.png" alt="MacBookのキーボードでCaps LockにABC、fnに韓国語と日本語を割り当てた図" width="100%">

## macOS標準が不便な理由

- Caps Lockで行ける英語が、fnにも入っています。
- fnは最近使った順に切り替わるため、同じ言語から押しても行き先が毎回変わります。
- 1つ行き過ぎると、もう一周しなければなりません。

<img src="docs/images/demo-macos.gif" alt="macOS標準で4言語を使う様子。ABCがCaps Lockとfnの両方にあり、韓国語からfnを1回押すと日本語へ、しばらく後には中国語へ移り、韓国語を1つ行き過ぎると戻るのにさらに3回かかる" width="100%">

## 3言語はいつでも1回

どの言語をどのキーに置くかは自分で決めます。fnに2つ、Caps Lockに1つでも、その逆でもかまいません。どちらでも、ほかの2つの言語へ1回で切り替わり、決めた順番は変わりません。

<img src="docs/images/demo.gif" alt="FnCapsでfnに韓国語・日本語、Caps LockにABCを置いた配置と、Caps LockにABC・韓国語、fnに日本語を置いた配置のどちらでも、どの言語へも1回で切り替わるデモ" width="100%">

## 4言語は最大2回

2つのキーに2言語ずつ分ければ、どの言語へも最大2回で切り替わります。よく使う言語に好きなショートカットを割り当てれば、その言語へ直接切り替わります（下の例では⌥C）。

<img src="docs/images/demo-four.gif" alt="fnに韓国語・日本語、Caps LockにABC・中国語ピンインを置いて最大2回で切り替え、設定で中国語を指定ショートカット⌥Cに割り当ててfn・Caps Lock・⌥Cで4言語をそれぞれ1回で切り替えるデモ" width="100%">

## 入力ソースは18個まで

fn、Caps Lock、指定ショートカットにそれぞれ最大6個ずつ置けます。指定ショートカットは⌃ ⌥ ⇧ ⌘の1つ以上と別のキーを組み合わせて自分で決めます。

<img src="docs/images/readme/slots.png" alt="Caps Lock、fn、指定ショートカット（⌃ ⌥ ⇧ ⌘の組み合わせ）にそれぞれ6個ずつ入力ソースを置いた図" width="100%">

## ドラッグして配置

どの言語をどのキーに置くか、どの順番で切り替えるかを「設定」でドラッグして並べ替えます。推奨配置も提案します。

<img src="docs/images/demo-settings.gif" alt="FnCapsの設定で、言語をCaps Lockとfnの間でドラッグして移し、順番を変える様子" width="100%">

## キー本来の働きはそのまま

<table>
  <tr>
    <td width="33%" align="center" valign="top"><img src="docs/images/readme/tile-hold.png" alt="緑色のランプが点いたCaps Lockキー" width="100%"><br><b>長押しでCaps Lock</b><br>長押しすると通常どおりCaps Lockをオン・オフできます。</td>
    <td width="33%" align="center" valign="top"><img src="docs/images/readme/tile-fkeys.png" alt="fnキーとF5キー" width="100%"><br><b>fnの組み合わせもそのまま</b><br>fn+F1〜F12はいつもどおり動作します。</td>
    <td width="33%" align="center" valign="top"><img src="docs/images/readme/tile-private.png" alt="鍵アイコンの付いたキー" width="100%"><br><b>入力した文字は記録しません</b><br>ソースコードはすべて公開しています。</td>
  </tr>
</table>

## インストール

<a id="homebrew"></a>

### Homebrew

```sh
brew install --cask Seo650/tap/fncaps
```

Homebrewからこのcaskを信頼するか尋ねられたら、`y` を押します。

Homebrewでインストールすると、`FnCaps.app`のmacOS隔離（quarantine）属性が削除されるため、「このまま開く」は表示されません。

### GitHub Releases

1. [Releases](https://github.com/Seo650/FnCaps/releases/latest)から最新の`FnCaps-x.y.z.dmg`をダウンロードします。
2. 開きます。
3. `FnCaps.app`を`Applications`フォルダにドラッグします。

> **初回起動時:** Homebrewでインストールした場合、「このまま開く」は表示されません。DMGを直接ダウンロードした場合は、FnCapsがAppleによる公証を受けていないため、初回起動時にmacOSが「このまま開く」を求めます。システム設定 > プライバシーとセキュリティを開き、「このまま開く」をクリックします。手順は[このまま開く](#open-anyway)にあります。

> FnCapsは1.0まで初期開発の段階です。

## 初回起動

FnCapsを開くと、アクセシビリティの権限とキーの配置を順に案内します。FnCapsはfnとCaps Lockの押下を検知するためにこの権限を必要とします。すべての設定は、あとからFnCapsの設定で変更できます。

macOS 27.3以降では、FnCapsはリストに自動では表示されません。システム設定 > プライバシーとセキュリティ > システムとアプリの保護の上書きで + を押し、「最近の要求」からFnCapsを選んでから、左側の「システム保護を上書き」を選択します（「アプリを選択」ではありません）。開いたシートで各行の「OK」を押し、次に「システムとアプリの保護の上書きを許可」を押します（パスワードまたは Touch ID）。macOS 14〜27.2では、アクセシビリティのリストでFnCapsをオンにします。

## 動作環境

- macOS 14 Sonoma以降、Apple siliconまたはIntel。macOS 27で動作確認しています。macOS 14〜26でも動作するはずですが、確認はしていません。問題があれば、[Issue](https://github.com/Seo650/FnCaps/issues)を作成するか、FnCapsの「問題を報告」から知らせてください。
- アクセシビリティの権限。FnCapsがfnとCaps Lockの押下を検知するために必要です。macOS 27.3以降では、システム設定 > プライバシーとセキュリティ > システムとアプリの保護の上書きで + を押してFnCapsを追加し、「システム保護を上書き」を選択します。

## 詳しく見る

<a id="open-anyway"></a>

<details>
<summary><b>このまま開く</b></summary>

Homebrewでインストールした場合は、このセクションを飛ばせます。DMGを直接ダウンロードした場合、FnCapsは独自の証明書で署名されておりAppleによる公証を受けていないため、初回起動時にmacOSが「このまま開く」を求めます。その後は表示されません。

1. FnCapsを開きます（DMGを開くときにブロックされた場合はDMGも同じです）。macOSが検証できないと表示します。「完了」をクリックします。
2. システム設定 > プライバシーとセキュリティを開きます。
3. 「セキュリティ」で「このまま開く」をクリックします。
4. パスワードを入力するかTouch IDを使用し、「開く」をクリックします。

「このまま開く」ボタンは、ブロックされた起動のあとにだけ表示され、約1時間残ります。表示されない場合は、FnCapsをもう一度開きます。コマンドラインを使う場合は、次でブロックを解除できます:

```sh
xattr -dr com.apple.quarantine /Applications/FnCaps.app
```

</details>

<details>
<summary><b>アップデート</b></summary>

FnCapsは1日に1回、新しいバージョンがあるか確認します。インストールするには、FnCapsの設定を開き、「FnCapsについて」で「アップデート」をクリックします。「アップデート」をクリックするまで何もインストールされません。Homebrewでインストールした場合も同じ方法で更新できます。

アップデート後もアクセシビリティの権限は保持されます。すべてのリリースが同じ証明書で署名されているためです。

</details>

<details>
<summary><b>FnCapsが送信する情報</b></summary>

FnCapsは入力した内容を記録しません。インターネットに接続するのは次の2つの場合です。

- アップデートの確認: 1日に1回、最新リリースをGitHub APIに問い合わせます。リクエストに含まれるのはアプリのバージョンだけで、あなたに関する情報は含まれません。
- 問題を報告: 「送信」をクリックするまで何も送信されません。報告には、入力したメッセージ、入力した場合のメールアドレス、アプリとmacOSのバージョン、Macの機種、キーボードの種類、FnCapsの設定、入力ソース、最近の動作記録、および1日の上限にだけ使われるランダムなインストール番号が含まれます。入力した内容、シリアル番号、その他のデバイスIDは含まれません。送信前にすべての内容を確認できます。報告は、開発者だけが読める非公開のリポジトリに保存されます。
- 報告の上限: インストールごとに1日5件、1つのネットワークアドレスからは1分間に5件です。

</details>

<details>
<summary><b>既知の制限</b></summary>

- パスワード欄: macOSはパスワード欄を英語のまま扱うため、FnCapsはそこで言語を切り替えません。また、Caps Lockを長押ししてもCaps Lockはオンになりません。
- 「前の入力ソースを選択」ショートカット（既定は Control+Space）: Caps Lockでの切り替えを使う間は一時的に変更され、除外アプリでも維持されます。FnCapsをオフ・終了するかCaps Lockリストを空にすると元に戻ります。
- 言語インジケータ: キーをすばやく押すと、カーソルの横にmacOSが表示する小さなインジケータが、実際に使用中の言語と異なる言語を示すことがあります。メニューバーには正しい言語が表示されます。
- 英語の配列: FnCapsはABCとU.S.を英語として扱います。ABC – AZERTYとABC – QWERTZはフランス語とドイツ語として扱います。
- Karabiner-Elementsとgksdud: これらのアプリは同じキーを変更します。`caps_lock`を使うKarabinerのルールがあると、FnCapsがキーを認識する前にそのルールがキーを取得します。どちらかが動作している間は、FnCapsが警告を表示します。
- 未検証(動作する見込み): 外付けキーボードの抜き差し、macOS 14から26、Apple siliconのMacBook Air以外のMac。

</details>

<details>
<summary><b>復元</b></summary>

Caps Lockが動作しなくなった場合:

- FnCapsで、メニューバーのアイコンから「FnCapsをオフにしてキーを復元」を選択するか、設定 > 一般の「元に戻す」をクリックします。FnCapsがオフになり、Caps Lockと入力ソースのショートカットが使う前の状態に戻ります。再び使うときはFnCapsをオンにします。
- FnCapsが動作していない場合(クラッシュした後など)は、Caps Lockの再マップが残り、何も動作しないことがあります。ターミナルで再マップを解除してから、FnCapsをもう一度開きます:

  ```sh
  hidutil property --set '{"UserKeyMapping":[]}'
  ```

- このリポジトリをクローンした場合は、次のスクリプトで再マップを解除し、入力ソースのショートカットも復元できます:

  ```sh
  scripts/caps-recover.sh --restore
  ```

FnCapsを終了してもControl+Spaceで入力ソースが切り替わらない場合は、システム設定 > キーボード > キーボードショートカット > 入力ソース >「前の入力ソースを選択」を確認します。「FnCapsをオフにしてキーを復元」はこれをFnCapsを使う前の状態に戻します。

</details>

<details>
<summary><b>アンインストール</b></summary>

先にFnCapsを終了します。終了すると、Caps Lockと入力ソースのショートカットが元の状態に戻ります。そのあと次を実行します:

```sh
brew uninstall --cask fncaps
```

または、`FnCaps.app`を`/Applications`からゴミ箱に移動します。設定も削除する場合は、`brew uninstall --zap --cask fncaps`を使います。

</details>

<details>
<summary><b>ソースからビルド</b></summary>

```sh
swift build
scripts/build-app.sh
```

`scripts/build-app.sh`は`build/FnCaps.app`を作成します。「FnCaps Dev Local」証明書がある場合はそれで署名し、ない場合はアドホック署名で署名します。アドホック署名の場合、ビルドのたびにmacOSがアクセシビリティの権限を再度求めます。`scripts/make-local-identity.sh`はローカル証明書を作成します。

</details>

## コントリビューション

Issueとプルリクエストを歓迎します。

- **問題を報告:** [Issue](https://github.com/Seo650/FnCaps/issues)を作成するか、FnCapsの設定にある「問題を報告」から送れます。
- **翻訳を修正:** アプリとこのREADMEは10言語に翻訳されています。ほとんどの翻訳はネイティブスピーカーによる確認を受けていないため、翻訳の修正は特に歓迎します。
- **スターを付ける:** [GitHubスター](https://github.com/Seo650/FnCaps)が増えると、ほかの人がFnCapsを見つけやすくなります。

## コーヒーを1杯

FnCapsは無料です。AIなしでは作れなかったアプリですが、AIのサブスクリプション代はとっくにコーヒー代を上回っています。コーヒー1杯のご支援は、その支払いの足しにします。

<a href="https://buymeacoffee.com/seo650"><img src="docs/images/readme/btn-coffee.png" alt="Buy Me a Coffee" height="48"></a>

## ライセンス

MIT。詳細は[LICENSE](LICENSE)を参照してください。
