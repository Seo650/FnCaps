<div align="center">

<img src="docs/images/readme/icon.png" alt="FnCaps" width="128">

# FnCaps

**Changez de langue sur Mac avec deux touches, fn et Caps Lock**

Une application de barre des menus pour ceux qui écrivent avec trois sources de saisie ou plus. Gratuite et open source, macOS 14 ou ultérieur.

<a href="https://github.com/Seo650/FnCaps/releases/latest"><img src="docs/images/readme/btn-download.png" alt="Télécharger pour Mac" height="48"></a>&nbsp;&nbsp;<a href="#homebrew"><img src="docs/images/readme/btn-brew.png" alt="Homebrew" height="48"></a>

[English](README.md) | [한국어](README.ko.md) | [日本語](README.ja.md) | [简体中文](README.zh-Hans.md) | [繁體中文](README.zh-Hant.md) | [Українська](README.uk.md) | [Русский](README.ru.md) | Français | [Español](README.es.md) | [Deutsch](README.de.md)

</div>

FnCaps répartit vos sources de saisie entre deux touches : fn (🌐) et Caps Lock.

<img src="docs/images/readme/hero.png" alt="Clavier de MacBook avec ABC sur Caps Lock et le coréen et le japonais sur fn" width="100%">

## Pourquoi le réglage par défaut de macOS est gênant

- L'anglais est déjà sur Caps Lock, mais il revient aussi sur fn.
- fn suit l'ordre d'utilisation récente : le même appui depuis la même langue ne mène pas toujours au même endroit.
- Une langue de trop, et il faut refaire tout le tour.

<img src="docs/images/demo-macos.gif" alt="macOS par défaut avec quatre langues : ABC est à la fois sur Caps Lock et sur fn, un appui sur fn depuis le coréen mène au japonais puis, plus tard, au chinois, et dépasser le coréen demande trois appuis de plus pour y revenir" width="100%">

## Trois langues, toujours en un appui

Vous choisissez quelle langue va sur quelle touche : deux sur fn et une sur Caps Lock, ou l'inverse. Dans les deux cas, les deux autres langues sont toujours à un seul appui, et l'ordre reste celui que vous avez défini.

<img src="docs/images/demo.gif" alt="FnCaps avec le coréen et le japonais sur fn et ABC sur Caps Lock, puis ABC et le coréen sur Caps Lock et le japonais sur fn, chaque langue étant accessible en un appui dans les deux cas" width="100%">

## Quatre langues, deux appuis maximum

Réparties deux par deux, toutes les langues sont accessibles en deux appuis au plus. Attribuez le raccourci de votre choix à une langue fréquente pour y passer directement (⌥C dans l'exemple ci-dessous).

<img src="docs/images/demo-four.gif" alt="Quatre langues réparties entre fn (coréen et japonais) et Caps Lock (ABC et chinois pinyin) en deux pressions au maximum, puis le chinois est glissé sur le raccourci ⌥C pour atteindre chaque langue en une pression avec fn, Caps Lock et ⌥C" width="100%">

## Jusqu'à 18 sources de saisie

Placez jusqu'à 6 sources de saisie sur fn, 6 sur Caps Lock et 6 dans les raccourcis attribués. Un raccourci associe une ou plusieurs touches parmi ⌃ ⌥ ⇧ ⌘ à une autre touche.

<img src="docs/images/readme/slots.png" alt="Six sources de saisie sur Caps Lock, fn et les raccourcis attribués avec ⌃ ⌥ ⇧ ⌘" width="100%">

## Glissez pour organiser

Glissez chaque langue vers la touche et l'ordre voulus dans les réglages. FnCaps propose aussi des dispositions recommandées.

<img src="docs/images/demo-settings.gif" alt="Déplacement des langues entre Caps Lock et fn et changement de leur ordre dans les réglages de FnCaps" width="100%">

## Vos touches gardent leur rôle

<table>
  <tr>
    <td width="33%" align="center" valign="top"><img src="docs/images/readme/tile-hold.png" alt="Touche Caps Lock avec son voyant vert allumé" width="100%"><br><b>Maintenir pour Caps Lock</b><br>Maintenez la touche pour activer ou désactiver Caps Lock.</td>
    <td width="33%" align="center" valign="top"><img src="docs/images/readme/tile-fkeys.png" alt="Touche fn et touche F5" width="100%"><br><b>Les raccourcis fn fonctionnent toujours</b><br>fn+F1 à F12 réagissent comme d'habitude.</td>
    <td width="33%" align="center" valign="top"><img src="docs/images/readme/tile-private.png" alt="Touche ornée d'un cadenas" width="100%"><br><b>Votre frappe n'est pas enregistrée</b><br>Tout le code source est public.</td>
  </tr>
</table>

## Installation

<a id="homebrew"></a>

### Homebrew

```sh
brew install --cask Seo650/tap/fncaps
```

Si Homebrew vous demande si vous faites confiance à ce cask, appuyez sur `y`.

L'installation avec Homebrew supprime l'attribut de quarantaine (quarantine) macOS de `FnCaps.app` : « Ouvrir quand même » n'apparaît donc pas.

### GitHub Releases

1. Téléchargez le dernier `FnCaps-x.y.z.dmg` depuis [Releases](https://github.com/Seo650/FnCaps/releases/latest).
2. Ouvrez-le.
3. Glissez `FnCaps.app` dans le dossier `Applications`.

> **Premier lancement :** l'installation avec Homebrew n'affiche pas « Ouvrir quand même ». Si vous téléchargez le DMG directement, macOS demande « Ouvrir quand même » au premier lancement car FnCaps n'est pas notariée par Apple. Ouvrez Réglages Système > Confidentialité et sécurité, puis cliquez sur Ouvrir quand même. Les étapes sont dans [Ouvrir quand même](#open-anyway).

> FnCaps est en développement précoce jusqu'à la version 1.0.

## Premier lancement

Au premier lancement, FnCaps vous guide dans l'autorisation Accessibilité et la disposition des touches. FnCaps a besoin de cette autorisation pour détecter les pressions sur fn et Caps Lock. Vous pouvez tout modifier plus tard dans les réglages de FnCaps.

Sous macOS 27.3 ou ultérieur, FnCaps n'apparaît pas d'elle-même dans la liste. Ouvrez Réglages Système > Confidentialité et sécurité > Ignorer les protections du système et des apps, cliquez sur +, choisissez FnCaps dans « Demande récente », puis choisissez à gauche « Ignorer les protections système » (et non « Choisir des apps »). Dans la feuille développée, cliquez sur « OK » sur chaque ligne, puis sur « Permettre d’ignorer les protections du système et des apps » (mot de passe ou Touch ID). Sous macOS 14 à 27.2, activez FnCaps dans la liste Accessibilité.

## Configuration requise

- macOS 14 Sonoma ou version ultérieure, Apple silicon ou Intel. Testée sous macOS 27. FnCaps devrait aussi fonctionner sous macOS 14 à 26, mais ces versions ne sont pas testées. Si quelque chose ne fonctionne pas, ouvrez une [issue](https://github.com/Seo650/FnCaps/issues) ou utilisez « Signaler un bug » dans FnCaps.
- L'autorisation Accessibilité. FnCaps en a besoin pour détecter les pressions sur fn et Caps Lock. Sous macOS 27.3 ou ultérieur, ouvrez Réglages Système > Confidentialité et sécurité > Ignorer les protections du système et des apps, cliquez sur +, ajoutez FnCaps et choisissez « Ignorer les protections système ».

## En savoir plus

<a id="open-anyway"></a>

<details>
<summary><b>Ouvrir quand même</b></summary>

Si vous avez installé FnCaps avec Homebrew, vous pouvez ignorer cette section. Si vous avez téléchargé le DMG directement, FnCaps est signée avec son propre certificat et n'est pas notariée par Apple : macOS demande donc « Ouvrir quand même » au premier lancement. Ensuite, FnCaps s'ouvre normalement.

1. Ouvrez FnCaps (ou le DMG, si macOS le bloque). macOS indique qu'il ne peut pas le vérifier. Cliquez sur Terminé.
2. Ouvrez Réglages Système > Confidentialité et sécurité.
3. Sous Sécurité, cliquez sur Ouvrir quand même.
4. Saisissez votre mot de passe ou utilisez Touch ID, puis cliquez sur Ouvrir.

Le bouton Ouvrir quand même n'apparaît qu'après un lancement bloqué et reste environ une heure. S'il a disparu, ouvrez FnCaps à nouveau. Si vous préférez la ligne de commande, ceci supprime le blocage :

```sh
xattr -dr com.apple.quarantine /Applications/FnCaps.app
```

</details>

<details>
<summary><b>Mises à jour</b></summary>

FnCaps vérifie l'existence d'une nouvelle version une fois par jour. Pour l'installer, ouvrez les réglages de FnCaps, allez dans À propos de FnCaps et cliquez sur Mettre à jour. Rien n'est installé tant que vous n'avez pas cliqué sur Mettre à jour. Les utilisateurs de Homebrew mettent à jour de la même façon.

Les mises à jour conservent l'autorisation Accessibilité, car chaque version est signée avec le même certificat.

</details>

<details>
<summary><b>Ce que FnCaps envoie</b></summary>

FnCaps n'enregistre pas ce que vous tapez. Elle se connecte à internet dans deux cas.

- Vérification des mises à jour : une fois par jour, FnCaps interroge l'API GitHub pour connaître la dernière version. La requête contient la version de l'application et rien d'autre sur vous.
- Signaler un bug : rien n'est envoyé tant que vous n'avez pas cliqué sur Envoyer. Un rapport contient votre message, votre adresse e-mail si vous en saisissez une, les versions de l'application et de macOS, le modèle de Mac, le type de clavier, vos réglages FnCaps, vos sources de saisie, le journal d'activité récent et un numéro d'installation aléatoire utilisé uniquement pour la limite quotidienne. Il ne contient pas ce que vous tapez, ni les numéros de série, ni d'autres identifiants d'appareil. Vous pouvez tout lire avant l'envoi. Les rapports sont stockés dans un dépôt privé que seul le développeur peut lire.
- Limites des rapports : cinq rapports par jour pour chaque installation, et cinq par minute depuis une même adresse réseau.

</details>

<details>
<summary><b>Limitations connues</b></summary>

- Champs de mot de passe : macOS conserve les champs de mot de passe en anglais, FnCaps ne change donc pas de langue dans ces champs, et maintenir Caps Lock n'active pas Caps Lock.
- Raccourci « Sélectionner la méthode de saisie précédente » (Control+Space par défaut) : temporairement réattribué tant que le changement par Caps Lock est actif, y compris dans les apps exclues. Il revient en désactivant ou quittant FnCaps, ou en vidant la liste Caps Lock.
- Indicateur de langue : lorsque vous appuyez vite sur les touches, le petit indicateur que macOS affiche près du curseur peut indiquer une autre langue que celle en cours. La barre des menus indique la bonne.
- Disposition anglaise : FnCaps traite ABC et U.S. comme de l'anglais. ABC – AZERTY et ABC – QWERTZ comptent comme du français et de l'allemand.
- Karabiner-Elements et gksdud : ces applications modifient les mêmes touches. Une règle Karabiner qui utilise `caps_lock` prend la touche avant que FnCaps ne la voie. FnCaps affiche un avertissement tant que l'une d'elles est en cours d'exécution.
- Non testé, censé fonctionner : débrancher et rebrancher un clavier externe, macOS 14 à 26, et des Macs autres qu'un MacBook Air Apple silicon.

</details>

<details>
<summary><b>Récupération</b></summary>

Si Caps Lock cesse de fonctionner :

- Dans FnCaps, choisissez Désactiver et rétablir les touches dans le menu de l'icône de la barre des menus, ou cliquez sur Rétablir maintenant dans Réglages > Général. Cela désactive FnCaps et remet Caps Lock et le raccourci de méthode de saisie dans leur état initial ; réactivez FnCaps pour l'utiliser de nouveau.
- Si FnCaps n'est pas en cours d'exécution, par exemple après un plantage, Caps Lock peut rester remappée et ne rien faire. Effacez le remappage dans Terminal, puis ouvrez FnCaps à nouveau :

  ```sh
  hidutil property --set '{"UserKeyMapping":[]}'
  ```

- Si vous avez cloné ce dépôt, le script efface le remappage et rétablit aussi le raccourci de source de saisie :

  ```sh
  scripts/caps-recover.sh --restore
  ```

Si Control+Space ne change toujours pas de source de saisie après avoir quitté FnCaps, vérifiez Réglages Système > Clavier > Raccourcis clavier > Méthodes de saisie > « Sélectionner la méthode de saisie précédente ». Désactiver et rétablir les touches la remet dans l'état où elle était avant FnCaps.

</details>

<details>
<summary><b>Désinstallation</b></summary>

Quittez d'abord FnCaps. La fermeture remet Caps Lock et le raccourci de source de saisie dans leur état précédent. Exécutez ensuite :

```sh
brew uninstall --cask fncaps
```

Ou placez `FnCaps.app` de `/Applications` dans la corbeille. Pour supprimer aussi les réglages, utilisez `brew uninstall --zap --cask fncaps`.

</details>

<details>
<summary><b>Compiler depuis la source</b></summary>

```sh
swift build
scripts/build-app.sh
```

`scripts/build-app.sh` crée `build/FnCaps.app`. Il signe avec le certificat « FnCaps Dev Local » lorsqu'il existe, et avec une signature ad hoc sinon. Avec une signature ad hoc, macOS redemande l'autorisation Accessibilité après chaque compilation. `scripts/make-local-identity.sh` crée le certificat local.

</details>

## Contribution

Les signalements et les demandes de fusion sont les bienvenus.

- **Signaler un bug :** ouvrez une [issue](https://github.com/Seo650/FnCaps/issues) ou utilisez « Signaler un bug » dans les réglages de FnCaps.
- **Corriger une traduction :** L'application et ce README sont traduits en dix langues. La plupart des traductions n'ont pas été relues par des locuteurs natifs, les corrections de traduction sont donc particulièrement bienvenues.
- **Ajouter une étoile :** une [étoile sur GitHub](https://github.com/Seo650/FnCaps) aide d'autres personnes à trouver FnCaps.

## Offrir un café

FnCaps est gratuite. Elle n'existerait pas sans l'IA, et mes abonnements IA dépassent depuis longtemps mon budget café. Un café aide à régler la facture.

<a href="https://buymeacoffee.com/seo650"><img src="docs/images/readme/btn-coffee.png" alt="Buy Me a Coffee" height="48"></a>

## Licence

MIT. Voir [LICENSE](LICENSE).
