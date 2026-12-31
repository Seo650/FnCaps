# FnCaps

[English](README.md) | [한국어](README.ko.md) | [日本語](README.ja.md) | [简体中文](README.zh-Hans.md) | [繁體中文](README.zh-Hant.md) | [Українська](README.uk.md) | [Русский](README.ru.md) | Français | [Español](README.es.md) | [Deutsch](README.de.md)

FnCaps est une application de barre des menus pour macOS destinée à ceux qui utilisent trois sources de saisie ou plus et trouvent le passage de l'une à l'autre lent.

<img src="docs/images/demo.gif" alt="macOS parcourt le coréen, ABC et le japonais en deux pressions sur fn, tandis que FnCaps place le coréen et le japonais sur fn et ABC sur Caps Lock pour atteindre chacun en une pression, puis montre la même chose avec l'ukrainien, le russe et ABC" width="760">

Cela fonctionne aussi avec quatre langues : à raison de deux par touche, il faut au plus deux pressions, et si vous attribuez un raccourci à une langue, vous y accédez directement.

<img src="docs/images/demo-four.gif" alt="Quatre langues réparties entre fn (coréen et japonais) et Caps Lock (ABC et chinois pinyin) en deux pressions au maximum, puis le chinois est glissé sur le raccourci ⌥C pour atteindre chaque langue en une pression avec fn, Caps Lock et ⌥C" width="760">

Vous pouvez placer jusqu'à 6 sources de saisie sur fn, 6 sur Caps Lock et 6 sur des raccourcis attribués, soit jusqu'à 18 au total.

```sh
brew install --cask Seo650/tap/fncaps
```

Ou téléchargez `FnCaps-x.y.z.dmg` depuis [GitHub Releases](https://github.com/Seo650/FnCaps/releases/latest) (voir [Installation](#installation) et [Premier lancement](#premier-lancement) ci-dessous).

macOS offre une seule touche qui parcourt toutes les sources de saisie l'une après l'autre. Avec trois sources ou plus, il faut appuyer encore et encore jusqu'à ce que la langue voulue apparaisse, et si vous la dépassez d'un cran, il faut refaire tout le tour.

FnCaps répartit vos sources de saisie entre deux touches : fn (🌐) et Caps Lock.

- Chaque touche a sa propre liste et ne change qu'à l'intérieur de celle-ci.
- Vous décidez quelle langue va sur quelle touche. Par exemple, le coréen et le japonais sur fn et l'anglais sur Caps Lock.
- Une longue liste devient deux listes courtes. Avec les dispositions que FnCaps recommande, toute langue est à une pression si vous en utilisez trois, et à deux au maximum si vous en utilisez quatre, et votre frappe n'est pas interrompue.
- Avec plus de langues, vous pouvez attribuer son propre raccourci à une source de saisie et y accéder directement.
- Caps Lock change sans délai. Maintenez-la pour activer ou désactiver Caps Lock comme d'habitude.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/settings-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="docs/images/settings-light.png">
  <img alt="Réglages « Touches et langues » de FnCaps" src="docs/images/settings-light.png" width="760">
</picture>

> **Premier lancement :** l'installation avec Homebrew n'affiche pas « Ouvrir quand même ». Si vous téléchargez le DMG directement, macOS demande « Ouvrir quand même » au premier lancement car FnCaps n'est pas notariée par Apple. Ouvrez Réglages Système > Confidentialité et sécurité, puis cliquez sur Ouvrir quand même. Les étapes sont dans [Ouvrir quand même](#open-anyway).

> FnCaps est en développement précoce jusqu'à la version 1.0.

## Configuration requise

- macOS 14 Sonoma ou version ultérieure, Apple silicon ou Intel. Testée sous macOS 27. FnCaps devrait aussi fonctionner sous macOS 14 à 26, mais ces versions ne sont pas testées. Si quelque chose ne fonctionne pas, ouvrez une [issue](https://github.com/Seo650/FnCaps/issues) ou utilisez « Signaler un bug » dans FnCaps.
- L'autorisation Accessibilité. FnCaps en a besoin pour détecter les pressions sur fn et Caps Lock. Sous macOS 27.3 ou ultérieur, ouvrez Réglages Système > Confidentialité et sécurité > Ignorer les protections du système et des apps, cliquez sur +, ajoutez FnCaps et choisissez « Ignorer les protections système ».

## Installation

### Homebrew (recommandé)

```sh
brew install --cask Seo650/tap/fncaps
```

Si Homebrew vous demande si vous faites confiance à ce cask, appuyez sur `y`.

L'installation avec Homebrew supprime l'attribut de quarantaine (quarantine) macOS de `FnCaps.app` : « Ouvrir quand même » n'apparaît donc pas.

### GitHub Releases

1. Téléchargez le dernier `FnCaps-x.y.z.dmg` depuis [Releases](https://github.com/Seo650/FnCaps/releases/latest).
2. Ouvrez-le.
3. Glissez `FnCaps.app` dans le dossier `Applications`.

## Premier lancement

<a id="open-anyway"></a>

### Ouvrir quand même

Si vous avez installé FnCaps avec Homebrew, vous pouvez ignorer cette section. Si vous avez téléchargé le DMG directement, FnCaps est signée avec son propre certificat et n'est pas notariée par Apple : macOS demande donc « Ouvrir quand même » au premier lancement. Ensuite, FnCaps s'ouvre normalement.

1. Ouvrez FnCaps (ou le DMG, si macOS le bloque). macOS indique qu'il ne peut pas le vérifier. Cliquez sur Terminé.
2. Ouvrez Réglages Système > Confidentialité et sécurité.
3. Sous Sécurité, cliquez sur Ouvrir quand même.
4. Saisissez votre mot de passe ou utilisez Touch ID, puis cliquez sur Ouvrir.

Le bouton Ouvrir quand même n'apparaît qu'après un lancement bloqué et reste environ une heure. S'il a disparu, ouvrez FnCaps à nouveau. Si vous préférez la ligne de commande, ceci supprime le blocage :

```sh
xattr -dr com.apple.quarantine /Applications/FnCaps.app
```

### Configuration

Au premier lancement, FnCaps vous guide dans l'autorisation Accessibilité et la disposition des touches. FnCaps a besoin de cette autorisation pour détecter les pressions sur fn et Caps Lock. Vous pouvez tout modifier plus tard dans les réglages de FnCaps.

Sous macOS 27.3 ou ultérieur, FnCaps n'apparaît pas d'elle-même dans la liste. Ouvrez Réglages Système > Confidentialité et sécurité > Ignorer les protections du système et des apps, cliquez sur +, choisissez FnCaps dans « Demande récente », puis choisissez à gauche « Ignorer les protections système » (et non « Choisir des apps »). Dans la feuille développée, cliquez sur « OK » sur chaque ligne, puis sur « Permettre d’ignorer les protections du système et des apps » (mot de passe ou Touch ID). Sous macOS 14 à 27.2, activez FnCaps dans la liste Accessibilité.

## Mises à jour

FnCaps vérifie l'existence d'une nouvelle version une fois par jour. Pour l'installer, ouvrez les réglages de FnCaps, allez dans À propos de FnCaps et cliquez sur Mettre à jour. Rien n'est installé tant que vous n'avez pas cliqué sur Mettre à jour. Les utilisateurs de Homebrew mettent à jour de la même façon.

Les mises à jour conservent l'autorisation Accessibilité, car chaque version est signée avec le même certificat.

## Ce que FnCaps envoie

FnCaps n'enregistre pas ce que vous tapez. Elle se connecte à internet dans deux cas.

- Vérification des mises à jour : une fois par jour, FnCaps interroge l'API GitHub pour connaître la dernière version. La requête contient la version de l'application et rien d'autre sur vous.
- Signaler un bug : rien n'est envoyé tant que vous n'avez pas cliqué sur Envoyer. Un rapport contient votre message, votre adresse e-mail si vous en saisissez une, les versions de l'application et de macOS, le modèle de Mac, le type de clavier, vos réglages FnCaps, vos sources de saisie, le journal d'activité récent et un numéro d'installation aléatoire utilisé uniquement pour la limite quotidienne. Il ne contient pas ce que vous tapez, ni les numéros de série, ni d'autres identifiants d'appareil. Vous pouvez tout lire avant l'envoi. Les rapports sont stockés dans un dépôt privé que seul le développeur peut lire.
- Limites des rapports : cinq rapports par jour pour chaque installation, et cinq par minute depuis une même adresse réseau.

## Limitations connues

- Champs de mot de passe : macOS conserve les champs de mot de passe en anglais, FnCaps ne change donc pas de langue dans ces champs, et maintenir Caps Lock n'active pas Caps Lock.
- Control+Space : ne change pas de source de saisie tant que FnCaps est active. Cela fonctionne à nouveau lorsque FnCaps est désactivée ou quittée.
- Indicateur de langue : lorsque vous appuyez vite sur les touches, le petit indicateur que macOS affiche près du curseur peut indiquer une autre langue que celle en cours. La barre des menus indique la bonne.
- Disposition anglaise : FnCaps traite ABC et U.S. comme de l'anglais. ABC – AZERTY et ABC – QWERTZ comptent comme du français et de l'allemand.
- Karabiner-Elements et gksdud : ces applications modifient les mêmes touches. Une règle Karabiner qui utilise `caps_lock` prend la touche avant que FnCaps ne la voie. FnCaps affiche un avertissement tant que l'une d'elles est en cours d'exécution.
- Non testé, censé fonctionner : débrancher et rebrancher un clavier externe, macOS 14 à 26, et des Macs autres qu'un MacBook Air Apple silicon.

## Récupération

Si Caps Lock cesse de fonctionner :

- Dans FnCaps, choisissez Rétablir les touches dans le menu de l'icône de la barre des menus, ou cliquez sur Rétablir maintenant dans Réglages > Général. Cela remet Caps Lock et le raccourci de source de saisie dans l'état où ils étaient avant FnCaps.
- Si FnCaps n'est pas en cours d'exécution, par exemple après un plantage, Caps Lock peut rester remappée et ne rien faire. Effacez le remappage dans Terminal, puis ouvrez FnCaps à nouveau :

  ```sh
  hidutil property --set '{"UserKeyMapping":[]}'
  ```

- Si vous avez cloné ce dépôt, le script efface le remappage et rétablit aussi le raccourci de source de saisie :

  ```sh
  scripts/caps-recover.sh --restore
  ```

Si Control+Space ne change toujours pas de source de saisie après avoir quitté FnCaps, vérifiez Réglages Système > Clavier > Raccourcis clavier > Méthodes de saisie > « Sélectionner la méthode de saisie précédente ». Rétablir les touches la remet dans l'état où elle était avant FnCaps.

## Désinstallation

Quittez d'abord FnCaps. La fermeture remet Caps Lock et le raccourci de source de saisie dans leur état précédent. Exécutez ensuite :

```sh
brew uninstall --cask fncaps
```

Ou placez `FnCaps.app` de `/Applications` dans la corbeille. Pour supprimer aussi les réglages, utilisez `brew uninstall --zap --cask fncaps`.

## Compiler depuis la source

```sh
swift build
scripts/build-app.sh
```

`scripts/build-app.sh` crée `build/FnCaps.app`. Il signe avec le certificat « FnCaps Dev Local » lorsqu'il existe, et avec une signature ad hoc sinon. Avec une signature ad hoc, macOS redemande l'autorisation Accessibilité après chaque compilation. `scripts/make-local-identity.sh` crée le certificat local.

## Contribution

Les signalements et les demandes de fusion sont les bienvenus. L'application et ce README sont traduits en dix langues. La plupart des traductions n'ont pas été relues par des locuteurs natifs, les corrections de traduction sont donc particulièrement bienvenues.

## Licence

MIT. Voir [LICENSE](LICENSE).
