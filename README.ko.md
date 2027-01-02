<div align="center">

<img src="docs/images/readme/icon.png" alt="FnCaps" width="128">

# FnCaps

**fn과 Caps Lock, 두 키로 언어를 바꾸는 맥 메뉴 막대 앱**

입력 소스를 3개 이상 쓰는 사람을 위해 만들었습니다. 무료 오픈소스, macOS 14 이상.

<a href="https://github.com/Seo650/FnCaps/releases/latest"><img src="docs/images/readme/btn-download.png" alt="Mac용 내려받기" height="48"></a>&nbsp;&nbsp;<a href="#homebrew"><img src="docs/images/readme/btn-brew.png" alt="Homebrew" height="48"></a>

[English](README.md) | 한국어 | [日本語](README.ja.md) | [简体中文](README.zh-Hans.md) | [繁體中文](README.zh-Hant.md) | [Українська](README.uk.md) | [Русский](README.ru.md) | [Français](README.fr.md) | [Español](README.es.md) | [Deutsch](README.de.md)

</div>

FnCaps는 입력 소스를 fn(🌐)과 Caps Lock 두 키에 나눠 담습니다.

<img src="docs/images/readme/hero.png" alt="맥북 자판의 Caps Lock에 ABC, fn에 한국어와 일본어를 나눠 둔 그림" width="100%">

## 기본 macOS가 불편한 이유

- Caps Lock으로 갈 수 있는 영어가 fn에도 들어 있습니다.
- fn은 최근에 쓴 순서를 따르므로, 같은 자리에서 눌러도 가는 언어가 매번 달라집니다.
- 한 번 지나치면 한 바퀴를 다 돌아야 합니다.

<img src="docs/images/demo-macos.gif" alt="기본 macOS에서 네 언어를 쓰는 모습. ABC가 Caps Lock과 fn에 모두 있고, 한국어에서 fn을 한 번 누르면 일본어로 갔다가 나중에는 중국어로 가며, 한국어를 한 번 지나치면 세 번을 더 눌러야 돌아온다" width="100%">

## 3개국어는 언제나 한 번

어느 언어를 어느 키에 둘지는 직접 정합니다. fn에 두 개, Caps Lock에 한 개를 두어도 되고, 반대로 두어도 됩니다. 어느 쪽이든 다른 두 언어로 한 번에 가고, 정한 순서는 바뀌지 않습니다.

<img src="docs/images/demo.gif" alt="FnCaps가 fn에 한국어·일본어, Caps Lock에 ABC를 둔 배치와, Caps Lock에 ABC·한국어, fn에 일본어를 둔 배치에서 모두 한 번에 모든 언어로 가는 모습" width="100%">

## 4개국어는 최대 두 번

두 키에 둘씩 나눠 두면 어느 언어든 최대 두 번에 갑니다. 자주 쓰는 언어에 원하는 단축키를 지정하면 그 언어로 바로 갑니다(아래는 ⌥C로 정한 예).

<img src="docs/images/demo-four.gif" alt="fn에 한국어·일본어, Caps Lock에 ABC·중국어 병음을 두어 최대 두 번에 전환한 뒤, 중국어를 지정 단축키 ⌥C에 놓아 fn·Caps Lock·⌥C로 네 언어에 각각 한 번에 가는 모습" width="100%">

## 입력 소스 18개까지

fn, Caps Lock, 지정 단축키에 각각 최대 6개씩 둘 수 있습니다. 지정 단축키는 ⌃ ⌥ ⇧ ⌘ 가운데 하나 이상과 다른 키를 조합해 직접 정합니다.

<img src="docs/images/readme/slots.png" alt="Caps Lock, fn, 지정 단축키(⌃ ⌥ ⇧ ⌘ 조합)에 입력 소스를 여섯 개씩 둔 그림" width="100%">

## 끌어다 놓아 정합니다

어느 언어를 어느 키에 둘지, 어떤 순서로 넘길지 설정에서 끌어 옮깁니다. 앱이 권장 배치도 보여 줍니다.

<img src="docs/images/demo-settings.gif" alt="FnCaps 설정에서 언어를 Caps Lock과 fn 사이로 끌어 옮기고 순서를 바꾸는 모습" width="100%">

## 키의 원래 기능은 그대로

<table>
  <tr>
    <td width="33%" align="center" valign="top"><img src="docs/images/readme/tile-hold.png" alt="초록 불이 켜진 Caps Lock 키" width="100%"><br><b>길게 누르면 Caps Lock</b><br>대문자 잠금은 길게 눌러 켜고 끕니다.</td>
    <td width="33%" align="center" valign="top"><img src="docs/images/readme/tile-fkeys.png" alt="fn 키와 F5 키" width="100%"><br><b>fn 조합도 그대로</b><br>fn+F1~F12는 평소처럼 동작합니다.</td>
    <td width="33%" align="center" valign="top"><img src="docs/images/readme/tile-private.png" alt="자물쇠가 그려진 키" width="100%"><br><b>입력한 글자는 기록하지 않음</b><br>코드가 모두 공개돼 있습니다.</td>
  </tr>
</table>

## 설치

<a id="homebrew"></a>

### Homebrew

```sh
brew install --cask Seo650/tap/fncaps
```

Homebrew가 이 cask를 신뢰할지 물으면 `y`를 누릅니다.

Homebrew로 설치하면 `FnCaps.app`의 macOS 격리(quarantine) 속성을 지우므로 「그래도 열기」가 나오지 않습니다.

### GitHub Releases

1. [Releases](https://github.com/Seo650/FnCaps/releases/latest)에서 최신 `FnCaps-x.y.z.dmg`를 받습니다.
2. 엽니다.
3. `FnCaps.app`을 `Applications` 폴더로 끌어 넣습니다.

> **첫 실행:** Homebrew로 설치하면 「그래도 열기」가 나오지 않습니다. DMG를 직접 받아 설치하면 FnCaps가 Apple 공증을 받지 않아 처음 열 때 macOS가 「그래도 열기」를 묻습니다. 시스템 설정 > 개인정보 보호 및 보안을 열고 「그래도 열기」를 클릭합니다. 자세한 단계는 [그래도 열기](#open-anyway)에 있습니다.

> FnCaps는 1.0 전까지 초기 개발 단계입니다.

## 첫 실행

FnCaps가 열리면 손쉬운 사용 권한과 키 배치를 차례로 안내합니다. 권한은 fn과 Caps Lock 누름을 알아채는 데 필요합니다. 모든 항목은 나중에 FnCaps 설정에서 바꿀 수 있습니다.

macOS 27.3 이상에서는 FnCaps가 목록에 저절로 나타나지 않습니다. 시스템 설정 > 개인정보 보호 및 보안 > 시스템 및 앱 보호 기능 오버라이드에서 +를 누르고 최근 요청의 FnCaps를 고른 뒤 왼쪽의 「시스템 보호 기능 오버라이드」를 선택합니다(「앱 선택」이 아님). 펼쳐진 시트에서 항목마다 「확인」을 누르고 「‘시스템 및 앱 보호 기능 오버라이드’ 허용」을 누릅니다(암호 또는 Touch ID). macOS 14~27.2에서는 손쉬운 사용 목록에서 FnCaps를 켭니다.

## 요구 사항

- macOS 14 Sonoma 이상, Apple silicon 또는 Intel. macOS 27에서 시험했습니다. macOS 14~26에서도 동작할 것으로 보지만 시험하지는 않았습니다. 문제가 생기면 [이슈](https://github.com/Seo650/FnCaps/issues)를 열거나 FnCaps의 「문제 알리기」로 알려 주세요.
- 손쉬운 사용 권한. fn과 Caps Lock 누름을 알아채는 데 필요합니다. macOS 27.3 이상에서는 시스템 설정 > 개인정보 보호 및 보안 > 시스템 및 앱 보호 기능 오버라이드에서 +로 FnCaps를 추가하고 「시스템 보호 기능 오버라이드」를 선택합니다.

## 더 알아보기

<a id="open-anyway"></a>

<details>
<summary><b>그래도 열기</b></summary>

Homebrew로 설치했다면 이 절은 건너뛰어도 됩니다. DMG를 직접 받아 설치하면 FnCaps는 자체 인증서로 서명했고 Apple 공증을 받지 않아 처음 열 때 macOS가 「그래도 열기」를 묻습니다. 그 뒤에는 다시 묻지 않습니다.

1. FnCaps를 엽니다(DMG를 열 때 막히면 DMG도 같습니다). macOS가 확인할 수 없다고 합니다. 「완료」를 클릭합니다.
2. 시스템 설정 > 개인정보 보호 및 보안을 엽니다.
3. 「보안」 아래에서 「그래도 열기」를 클릭합니다.
4. 암호를 입력하거나 Touch ID를 쓴 뒤 「열기」를 클릭합니다.

「그래도 열기」 버튼은 실행이 막힌 뒤에만 나타나고 한 시간쯤 남아 있습니다. 사라졌으면 FnCaps를 다시 엽니다. 명령어가 편하면 아래로 차단을 풉니다.

```sh
xattr -dr com.apple.quarantine /Applications/FnCaps.app
```

</details>

<details>
<summary><b>업데이트</b></summary>

FnCaps는 하루 한 번 새 버전을 확인합니다. 설치하려면 FnCaps 설정에서 「FnCaps 정보」로 가 「업데이트」를 클릭합니다. 클릭하기 전에는 아무것도 설치하지 않습니다. Homebrew로 설치한 경우도 같습니다.

모든 릴리스를 같은 인증서로 서명하므로 업데이트해도 손쉬운 사용 권한이 유지됩니다.

</details>

<details>
<summary><b>FnCaps가 보내는 것</b></summary>

FnCaps는 입력한 글자를 기록하지 않습니다. 인터넷에 접속하는 경우는 두 가지입니다.

- 업데이트 확인: 하루 한 번 GitHub API에 최신 릴리스를 묻습니다. 요청에는 앱 버전만 들어가고, 사용자에 관한 다른 정보는 없습니다.
- 문제 알리기: 「보내기」를 클릭하기 전에는 아무것도 보내지 않습니다. 보내는 내용은 메시지, 적었다면 이메일, 앱과 macOS 버전, Mac 모델, 키보드 종류, FnCaps 설정, 입력 소스, 최근 동작 기록, 하루 횟수 제한에만 쓰는 무작위 설치 번호입니다. 입력한 글자, 일련번호와 그 밖의 기기 식별값은 들어가지 않습니다. 보내기 전에 전부 읽을 수 있습니다. 신고는 개발자만 볼 수 있는 비공개 저장소에 저장됩니다.
- 횟수 제한: 설치본 하나에 하루 5번, 같은 네트워크 주소에서 1분에 5번입니다.

</details>

<details>
<summary><b>알려진 한계</b></summary>

- 암호 입력란: macOS가 암호 입력란을 영어로 고정하므로 FnCaps가 언어를 전환하지 않고, Caps Lock을 길게 눌러도 Caps Lock이 켜지지 않습니다.
- 이전 입력 소스 선택 단축키(기본값 Control+Space): Caps Lock 전환을 쓰는 동안 임시로 바뀌며, 앱별 설정으로 제외한 앱에서도 유지됩니다. FnCaps를 끄거나 종료하거나 Caps Lock 목록을 비우면 돌아옵니다.
- 언어 표시: 키를 빠르게 누르면 macOS가 커서 옆에 보여 주는 작은 표시가 실제 언어와 다를 수 있습니다. 메뉴 막대 표시는 맞습니다.
- 영어 자판: FnCaps는 ABC와 U.S.를 영어로 봅니다. ABC – AZERTY와 ABC – QWERTZ는 프랑스어와 독일어로 봅니다.
- Karabiner-Elements와 gksdud: 같은 키를 바꾸는 앱입니다. `caps_lock`을 쓰는 Karabiner 규칙은 FnCaps보다 먼저 키를 가져갑니다. 둘 중 하나가 실행 중이면 FnCaps가 경고를 보여 줍니다.
- 시험하지 않았지만 동작할 것으로 보는 것: 외장 키보드를 뽑았다가 다시 연결하기, macOS 14~26, Apple silicon MacBook Air가 아닌 Mac.

</details>

<details>
<summary><b>복구</b></summary>

Caps Lock이 동작하지 않을 때:

- FnCaps 메뉴 막대 아이콘에서 「FnCaps 끄고 키 복구」를 고르거나, 설정 > 일반에서 「지금 복구」를 클릭합니다. FnCaps가 꺼지고 Caps Lock과 입력 소스 단축키가 쓰기 전 상태로 돌아갑니다. 다시 쓰려면 FnCaps를 켭니다.
- 충돌 등으로 FnCaps가 실행 중이 아니면 Caps Lock이 바뀐 채 남아 아무 동작도 하지 않을 수 있습니다. 터미널에서 아래를 실행한 뒤 FnCaps를 다시 엽니다.

  ```sh
  hidutil property --set '{"UserKeyMapping":[]}'
  ```

- 이 저장소를 복제했다면 아래 스크립트가 키 변경을 지우고 입력 소스 단축키도 되돌립니다.

  ```sh
  scripts/caps-recover.sh --restore
  ```

FnCaps를 종료한 뒤에도 Control+Space가 입력 소스를 전환하지 않으면 시스템 설정 > 키보드 > 키보드 단축키 > 입력 소스 > 「이전 입력 소스 선택」을 확인합니다. 「FnCaps 끄고 키 복구」가 이것을 FnCaps를 쓰기 전 상태로 되돌립니다.

</details>

<details>
<summary><b>삭제</b></summary>

먼저 FnCaps를 종료합니다. 종료하면 Caps Lock과 입력 소스 단축키가 원래대로 돌아갑니다. 그다음 아래를 실행합니다.

```sh
brew uninstall --cask fncaps
```

또는 `/Applications`의 `FnCaps.app`을 휴지통으로 옮깁니다. 설정까지 지우려면 `brew uninstall --zap --cask fncaps`를 씁니다.

</details>

<details>
<summary><b>소스에서 빌드</b></summary>

```sh
swift build
scripts/build-app.sh
```

`scripts/build-app.sh`는 `build/FnCaps.app`을 만듭니다. "FnCaps Dev Local" 인증서가 있으면 그것으로, 없으면 ad-hoc 서명으로 서명합니다. ad-hoc 서명이면 빌드할 때마다 macOS가 손쉬운 사용 권한을 다시 요구합니다. `scripts/make-local-identity.sh`가 로컬 인증서를 만듭니다.

</details>

## 기여

이슈와 풀 리퀘스트를 환영합니다.

- **문제 알리기:** [이슈](https://github.com/Seo650/FnCaps/issues)를 열거나 FnCaps 설정의 「문제 알리기」로 보냅니다.
- **번역 고치기:** 앱과 이 README는 10개 언어로 번역되어 있습니다. 대부분의 번역은 원어민 검수를 받지 않았으므로 번역 수정을 특히 환영합니다.
- **별 달기:** [GitHub 별](https://github.com/Seo650/FnCaps)이 늘면 다른 사람이 FnCaps를 찾기 쉬워집니다.

## 커피 한 잔

FnCaps는 무료입니다. AI 없이는 못 만들었을 앱인데, AI 구독료가 커피값을 넘은 지 오래입니다. 커피 한 잔 사 주시면 구독료에 보태겠습니다.

<a href="https://buymeacoffee.com/seo650"><img src="docs/images/readme/btn-coffee.png" alt="Buy Me a Coffee" height="48"></a>

## 라이선스

MIT. [LICENSE](LICENSE)를 참고합니다.
