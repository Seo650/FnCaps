# FnCaps

[English](README.md) | [한국어](README.ko.md) | 日本語 | [简体中文](README.zh-Hans.md) | [繁體中文](README.zh-Hant.md) | [Українська](README.uk.md) | [Русский](README.ru.md) | [Français](README.fr.md) | [Español](README.es.md) | [Deutsch](README.de.md)

FnCapsは、入力ソースを3つ以上使い、その切り替えが遅いと感じる方のためのmacOS用メニューバーアプリです。

<img src="docs/images/demo.gif" alt="macOS標準ではfnを2回押して韓国語・ABC・日本語を巡るところを、FnCapsではfnとCaps Lockに分けて1回で切り替え、ウクライナ語・ロシア語・ABCでも同様に示すデモ" width="760">

4言語にも対応します。2つのキーに2言語ずつ分ければ最大2回で切り替わり、1つの言語に指定ショートカットを割り当てればその言語へ直接移れます。

<img src="docs/images/demo-four.gif" alt="fnに韓国語・日本語、Caps LockにABC・中国語ピンインを置いて最大2回で切り替え、設定で中国語を指定ショートカット⌥Cに割り当ててfn・Caps Lock・⌥Cで4言語をそれぞれ1回で切り替えるデモ" width="760">

fn、Caps Lock、指定ショートカットにそれぞれ最大6個ずつ、合計で最大18個の入力ソースを置けます。

```sh
brew install --cask Seo650/tap/fncaps
```

または [GitHub Releases](https://github.com/Seo650/FnCaps/releases/latest) から `FnCaps-x.y.z.dmg` をダウンロードできます（詳しくは下の[インストール](#インストール)と[初回起動](#初回起動)を参照）。

macOSには、入力ソースを1つずつ順番に切り替えるキーが1つ用意されています。入力ソースが3つ以上あると、目的の言語になるまで何度も押す必要があり、1つ行き過ぎるとまた一周させなければなりません。

FnCapsは入力ソースをfn(🌐)とCaps Lockの2つのキーに分けます。

- それぞれのキーには独立したリストがあり、そのリストの中だけで切り替わります。
- どの言語をどちらのキーに置くかは自分で決めます。たとえば韓国語と日本語をfnに、英語をCaps Lockに置きます。
- 1つの長いリストが、2つの短いリストになります。FnCapsがおすすめする配置では、3言語ならどの言語も1回、4言語でも最大2回のキー操作で届くため、入力が中断されません。
- 言語が多い場合は、入力ソースに専用のショートカットを割り当てて、直接切り替えられます。
- Caps Lockは遅延なく切り替わります。長押しすると、これまでどおりCaps Lockのオン/オフになります。

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/settings-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="docs/images/settings-light.png">
  <img alt="FnCapsの「キーと言語」設定画面" src="docs/images/settings-light.png" width="760">
</picture>

> **初回起動時:** Homebrewでインストールした場合、「このまま開く」は表示されません。DMGを直接ダウンロードした場合は、FnCapsがAppleによる公証を受けていないため、初回起動時にmacOSが「このまま開く」を求めます。システム設定 > プライバシーとセキュリティを開き、「このまま開く」をクリックします。手順は[このまま開く](#open-anyway)にあります。

> FnCapsは1.0まで初期開発の段階です。

## 動作環境

- macOS 14 Sonoma以降、Apple siliconまたはIntel。macOS 27で動作確認しています。macOS 14〜26でも動作するはずですが、確認はしていません。問題があれば、[Issue](https://github.com/Seo650/FnCaps/issues)を作成するか、FnCapsの「問題を報告」から知らせてください。
- アクセシビリティの権限。FnCapsがfnとCaps Lockの押下を検知するために必要です。macOS 27.3以降では、システム設定 > プライバシーとセキュリティ > システムとアプリの保護の上書きで + を押してFnCapsを追加し、「システム保護を上書き」を選択します。

## インストール

### Homebrew（推奨）

```sh
brew install --cask Seo650/tap/fncaps
```

Homebrewからこのcaskを信頼するか尋ねられたら、`y` を押します。

Homebrewでインストールすると、`FnCaps.app`のmacOS隔離（quarantine）属性が削除されるため、「このまま開く」は表示されません。

### GitHub Releases

1. [Releases](https://github.com/Seo650/FnCaps/releases/latest)から最新の`FnCaps-x.y.z.dmg`をダウンロードします。
2. 開きます。
3. `FnCaps.app`を`Applications`フォルダにドラッグします。

## 初回起動

<a id="open-anyway"></a>

### このまま開く

Homebrewでインストールした場合は、このセクションを飛ばせます。DMGを直接ダウンロードした場合、FnCapsは独自の証明書で署名されておりAppleによる公証を受けていないため、初回起動時にmacOSが「このまま開く」を求めます。その後は表示されません。

1. FnCapsを開きます（DMGを開くときにブロックされた場合はDMGも同じです）。macOSが検証できないと表示します。「完了」をクリックします。
2. システム設定 > プライバシーとセキュリティを開きます。
3. 「セキュリティ」で「このまま開く」をクリックします。
4. パスワードを入力するかTouch IDを使用し、「開く」をクリックします。

「このまま開く」ボタンは、ブロックされた起動のあとにだけ表示され、約1時間残ります。表示されない場合は、FnCapsをもう一度開きます。コマンドラインを使う場合は、次でブロックを解除できます:

```sh
xattr -dr com.apple.quarantine /Applications/FnCaps.app
```

### セットアップ

FnCapsを開くと、アクセシビリティの権限とキーの配置を順に案内します。FnCapsはfnとCaps Lockの押下を検知するためにこの権限を必要とします。すべての設定は、あとからFnCapsの設定で変更できます。

macOS 27.3以降では、FnCapsはリストに自動では表示されません。システム設定 > プライバシーとセキュリティ > システムとアプリの保護の上書きで + を押し、「最近の要求」からFnCapsを選んでから、左側の「システム保護を上書き」を選択します（「アプリを選択」ではありません）。開いたシートで各行の「OK」を押し、次に「システムとアプリの保護の上書きを許可」を押します（パスワードまたは Touch ID）。macOS 14〜27.2では、アクセシビリティのリストでFnCapsをオンにします。

## アップデート

FnCapsは1日に1回、新しいバージョンがあるか確認します。インストールするには、FnCapsの設定を開き、「FnCapsについて」で「アップデート」をクリックします。「アップデート」をクリックするまで何もインストールされません。Homebrewでインストールした場合も同じ方法で更新できます。

アップデート後もアクセシビリティの権限は保持されます。すべてのリリースが同じ証明書で署名されているためです。

## FnCapsが送信する情報

FnCapsは入力した内容を記録しません。インターネットに接続するのは次の2つの場合です。

- アップデートの確認: 1日に1回、最新リリースをGitHub APIに問い合わせます。リクエストに含まれるのはアプリのバージョンだけで、あなたに関する情報は含まれません。
- 問題を報告: 「送信」をクリックするまで何も送信されません。報告には、入力したメッセージ、入力した場合のメールアドレス、アプリとmacOSのバージョン、Macの機種、キーボードの種類、FnCapsの設定、入力ソース、最近の動作記録、および1日の上限にだけ使われるランダムなインストール番号が含まれます。入力した内容、シリアル番号、その他のデバイスIDは含まれません。送信前にすべての内容を確認できます。報告は、開発者だけが読める非公開のリポジトリに保存されます。
- 報告の上限: インストールごとに1日5件、1つのネットワークアドレスからは1分間に5件です。

## 既知の制限

- パスワード欄: macOSはパスワード欄を英語のまま扱うため、FnCapsはそこで言語を切り替えません。また、Caps Lockを長押ししてもCaps Lockはオンになりません。
- Control+Space: FnCapsがオンの間は入力ソースを切り替えません。FnCapsをオフにするか終了すると、再び動作します。
- 言語インジケータ: キーをすばやく押すと、カーソルの横にmacOSが表示する小さなインジケータが、実際に使用中の言語と異なる言語を示すことがあります。メニューバーには正しい言語が表示されます。
- 英語の配列: FnCapsはABCとU.S.を英語として扱います。ABC – AZERTYとABC – QWERTZはフランス語とドイツ語として扱います。
- Karabiner-Elementsとgksdud: これらのアプリは同じキーを変更します。`caps_lock`を使うKarabinerのルールがあると、FnCapsがキーを認識する前にそのルールがキーを取得します。どちらかが動作している間は、FnCapsが警告を表示します。
- 未検証(動作する見込み): 外付けキーボードの抜き差し、macOS 14から26、Apple siliconのMacBook Air以外のMac。

## 復元

Caps Lockが動作しなくなった場合:

- FnCapsで、メニューバーのアイコンから「キーを復元」を選択するか、設定 > 一般の「元に戻す」をクリックします。これにより、Caps Lockと入力ソースのショートカットがFnCapsを使う前の状態に戻ります。
- FnCapsが動作していない場合(クラッシュした後など)は、Caps Lockの再マップが残り、何も動作しないことがあります。ターミナルで再マップを解除してから、FnCapsをもう一度開きます:

  ```sh
  hidutil property --set '{"UserKeyMapping":[]}'
  ```

- このリポジトリをクローンした場合は、次のスクリプトで再マップを解除し、入力ソースのショートカットも復元できます:

  ```sh
  scripts/caps-recover.sh --restore
  ```

FnCapsを終了してもControl+Spaceで入力ソースが切り替わらない場合は、システム設定 > キーボード > キーボードショートカット > 入力ソース >「前の入力ソースを選択」を確認します。「キーを復元」はこれをFnCapsを使う前の状態に戻します。

## アンインストール

先にFnCapsを終了します。終了すると、Caps Lockと入力ソースのショートカットが元の状態に戻ります。そのあと次を実行します:

```sh
brew uninstall --cask fncaps
```

または、`FnCaps.app`を`/Applications`からゴミ箱に移動します。設定も削除する場合は、`brew uninstall --zap --cask fncaps`を使います。

## ソースからビルド

```sh
swift build
scripts/build-app.sh
```

`scripts/build-app.sh`は`build/FnCaps.app`を作成します。「FnCaps Dev Local」証明書がある場合はそれで署名し、ない場合はアドホック署名で署名します。アドホック署名の場合、ビルドのたびにmacOSがアクセシビリティの権限を再度求めます。`scripts/make-local-identity.sh`はローカル証明書を作成します。

## コントリビューション

Issueとプルリクエストを歓迎します。アプリとこのREADMEは10言語に翻訳されています。ほとんどの翻訳はネイティブスピーカーによる確認を受けていないため、翻訳の修正は特に歓迎します。

## ライセンス

MIT。詳細は[LICENSE](LICENSE)を参照してください。
