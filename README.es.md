<div align="center">

<img src="docs/images/readme/icon.png" alt="FnCaps" width="128">

# FnCaps

**Cambie de idioma en su Mac con dos teclas, fn y Caps Lock**

Una app de barra de menús para quien escribe con tres o más fuentes de entrada. Gratuita y de código abierto, macOS 14 o posterior.

<a href="https://github.com/Seo650/FnCaps/releases/latest"><img src="docs/images/readme/btn-download.png" alt="Descargar para Mac" height="48"></a>&nbsp;&nbsp;<a href="#homebrew"><img src="docs/images/readme/btn-brew.png" alt="Homebrew" height="48"></a>

[English](README.md) | [한국어](README.ko.md) | [日本語](README.ja.md) | [简体中文](README.zh-Hans.md) | [繁體中文](README.zh-Hant.md) | [Українська](README.uk.md) | [Русский](README.ru.md) | [Français](README.fr.md) | Español | [Deutsch](README.de.md)

</div>

FnCaps reparte sus fuentes de entrada entre dos teclas: fn (🌐) y Caps Lock.

<img src="docs/images/readme/hero.png" alt="Teclado de MacBook con ABC en Caps Lock y coreano y japonés en fn" width="100%">

## Por qué resulta incómodo macOS por defecto

- El inglés ya está en Caps Lock, pero también aparece en fn.
- fn sigue el orden de uso reciente, así que la misma pulsación desde el mismo idioma puede llevar cada vez a un sitio distinto.
- Si se pasa de largo una vez, tiene que dar toda la vuelta.

<img src="docs/images/demo-macos.gif" alt="macOS por defecto con cuatro idiomas: ABC está tanto en Caps Lock como en fn, una pulsación de fn desde el coreano lleva al japonés y más tarde al chino, y pasarse del coreano exige tres pulsaciones más para volver" width="100%">

## Tres idiomas, siempre una pulsación

Usted decide qué idioma va en cada tecla: dos en fn y uno en Caps Lock, o al revés. En ambos casos, los otros dos idiomas quedan siempre a una sola pulsación, y el orden que elija no cambia.

<img src="docs/images/demo.gif" alt="FnCaps con coreano y japonés en fn y ABC en Caps Lock, y después ABC y coreano en Caps Lock y japonés en fn, con cada idioma a una sola pulsación en ambos casos" width="100%">

## Cuatro idiomas, como máximo dos pulsaciones

Repartidos de dos en dos, cualquier idioma queda como máximo a dos pulsaciones. Asigne el atajo que prefiera a un idioma habitual para pasar directamente a él (⌥C en el ejemplo de abajo).

<img src="docs/images/demo-four.gif" alt="Cuatro idiomas repartidos entre fn (coreano y japonés) y Caps Lock (ABC y chino pinyin) en hasta dos pulsaciones, y luego se arrastra chino al atajo ⌥C para ir a cada uno en una pulsación con fn, Caps Lock y ⌥C" width="100%">

## Hasta 18 fuentes de entrada

Puede poner hasta 6 fuentes de entrada en fn, 6 en Caps Lock y 6 en atajos asignados. Cada atajo combina una o más teclas de ⌃ ⌥ ⇧ ⌘ con otra tecla.

<img src="docs/images/readme/slots.png" alt="Seis fuentes de entrada en Caps Lock, fn y atajos asignados con ⌃ ⌥ ⇧ ⌘" width="100%">

## Arrastre para ordenar

Arrastre cada idioma a la tecla y al orden que quiera en Ajustes. FnCaps también sugiere distribuciones recomendadas.

<img src="docs/images/demo-settings.gif" alt="Idiomas que se arrastran entre Caps Lock y fn y cambian de orden en los ajustes de FnCaps" width="100%">

## Sus teclas mantienen su función

<table>
  <tr>
    <td width="33%" align="center" valign="top"><img src="docs/images/readme/tile-hold.png" alt="Tecla Caps Lock con la luz verde encendida" width="100%"><br><b>Mantener para Caps Lock</b><br>Mantenga pulsada la tecla para activar o desactivar Caps Lock.</td>
    <td width="33%" align="center" valign="top"><img src="docs/images/readme/tile-fkeys.png" alt="Tecla fn y tecla F5" width="100%"><br><b>Las combinaciones con fn siguen funcionando</b><br>fn+F1 a F12 funcionan como siempre.</td>
    <td width="33%" align="center" valign="top"><img src="docs/images/readme/tile-private.png" alt="Tecla con un candado" width="100%"><br><b>Lo que escribe no se registra</b><br>Todo el código fuente es público.</td>
  </tr>
</table>

## Instalación

<a id="homebrew"></a>

### Homebrew

```sh
brew install --cask Seo650/tap/fncaps
```

Si Homebrew le pregunta si confía en este cask, pulse `y`.

Al instalar con Homebrew se elimina el atributo de cuarentena (quarantine) de macOS de `FnCaps.app`, así que no aparece «Abrir igualmente».

### GitHub Releases

1. Descargue el archivo `FnCaps-x.y.z.dmg` más reciente desde [Releases](https://github.com/Seo650/FnCaps/releases/latest).
2. Ábralo.
3. Arrastre `FnCaps.app` a la carpeta `Applications`.

> **Primer inicio:** al instalar con Homebrew no aparece «Abrir igualmente». Si descarga el DMG directamente, macOS pide «Abrir igualmente» en el primer inicio porque Apple no ha notarizado FnCaps. Abra Ajustes del Sistema > Privacidad y seguridad y haga clic en Abrir igualmente. Los pasos están en [Abrir igualmente](#open-anyway).

> FnCaps está en desarrollo temprano hasta la versión 1.0.

## Primer inicio

Al abrirse, FnCaps le guía por el permiso de accesibilidad y la distribución de las teclas. FnCaps necesita el permiso para detectar las pulsaciones de fn y Caps Lock. Puede cambiar todo más adelante en los ajustes de FnCaps.

En macOS 27.3 o posterior, FnCaps no aparece por sí sola en la lista. Abra Ajustes del Sistema > Privacidad y seguridad > Anulación de las protecciones del sistema y las apps, haga clic en +, elija FnCaps en «Solicitudes recientes» y luego elija a la izquierda «Anular protecciones del sistema» (no «Seleccionar apps»). En la hoja desplegada, haga clic en «Aceptar» en cada fila y luego en «Permitir anular las protecciones del sistema y las apps» (contraseña o Touch ID). En macOS 14 a 27.2, active FnCaps en la lista de Accesibilidad.

## Requisitos

- macOS 14 Sonoma o posterior, Apple silicon o Intel. Probado en macOS 27. También debería funcionar en macOS 14 a 26, pero esas versiones no se han probado. Si algo falla, abra un [issue](https://github.com/Seo650/FnCaps/issues) o use Reportar error en FnCaps.
- Permiso de accesibilidad. FnCaps lo necesita para detectar las pulsaciones de fn y Caps Lock. En macOS 27.3 o posterior, abra Ajustes del Sistema > Privacidad y seguridad > Anulación de las protecciones del sistema y las apps, haga clic en +, añada FnCaps y elija «Anular protecciones del sistema».

## Más información

<a id="open-anyway"></a>

<details>
<summary><b>Abrir igualmente</b></summary>

Si instaló FnCaps con Homebrew, puede omitir esta sección. Si descargó el DMG directamente, FnCaps está firmada con su propio certificado y Apple no la ha notarizado, así que macOS pide «Abrir igualmente» en el primer inicio. Después, FnCaps se abre con normalidad.

1. Abra FnCaps (o el DMG, si macOS lo bloquea). macOS indica que no puede verificarlo. Haga clic en Aceptar.
2. Abra Ajustes del Sistema > Privacidad y seguridad.
3. En Seguridad, haga clic en Abrir igualmente.
4. Introduzca su contraseña o use Touch ID y, después, haga clic en Abrir.

El botón Abrir igualmente aparece solo después de un inicio bloqueado y permanece alrededor de una hora. Si ya no está, abra FnCaps de nuevo. Si prefiere la línea de comandos, esto elimina el bloqueo:

```sh
xattr -dr com.apple.quarantine /Applications/FnCaps.app
```

</details>

<details>
<summary><b>Actualizaciones</b></summary>

FnCaps busca una versión nueva una vez al día. Para instalarla, abra los ajustes de FnCaps, vaya a Acerca de FnCaps y haga clic en Actualizar. No se instala nada hasta que haga clic en Actualizar. Los usuarios de Homebrew actualizan de la misma forma.

Las actualizaciones conservan el permiso de accesibilidad, porque cada versión está firmada con el mismo certificado.

</details>

<details>
<summary><b>Qué envía FnCaps</b></summary>

FnCaps no registra lo que escribe. Se conecta a Internet en dos casos.

- Comprobación de actualizaciones: una vez al día, FnCaps pide a la API de GitHub la última versión. La solicitud incluye la versión de la app y nada más sobre usted.
- Reportar error: no se envía nada hasta que haga clic en Enviar. Un informe contiene su mensaje, su correo si lo indica, las versiones de la app y de macOS, el modelo de Mac, el tipo de teclado, sus ajustes de FnCaps, sus fuentes de entrada, el registro de actividad reciente y un número de instalación aleatorio que solo se usa para el límite diario. No contiene lo que escribe, números de serie ni otros identificadores del dispositivo. Puede leer todo antes de enviarlo. Los informes se guardan en un repositorio privado que solo el desarrollador puede leer.
- Límites de informes: cinco informes al día por instalación y cinco por minuto desde una misma dirección de red.

</details>

<details>
<summary><b>Limitaciones conocidas</b></summary>

- Campos de contraseña: macOS mantiene los campos de contraseña en inglés, así que FnCaps no cambia de idioma ahí, y mantener pulsada Caps Lock no activa Bloqueo Mayúsculas.
- Atajo «Seleccionar fuente de entrada anterior» (Control+Space por defecto): se reasigna temporalmente mientras el cambio con Caps Lock está activo, incluso en apps excluidas. Vuelve al desactivar o cerrar FnCaps, o al vaciar la lista de Caps Lock.
- Indicador de idioma: al pulsar las teclas rápido, el pequeño indicador que macOS muestra junto al cursor puede mostrar un idioma distinto del que se está usando. La barra de menús muestra el correcto.
- Distribución inglesa: FnCaps trata ABC y U.S. como inglés. ABC – AZERTY y ABC – QWERTZ cuentan como francés y alemán.
- Karabiner-Elements y gksdud: estas apps cambian las mismas teclas. Una regla de Karabiner que use `caps_lock` toma la tecla antes de que FnCaps la vea. FnCaps muestra un aviso mientras una de ellas está en ejecución.
- Sin probar, se espera que funcione: desconectar y volver a conectar un teclado externo, macOS 14 a 26 y Macs distintos de un MacBook Air con Apple silicon.

</details>

<details>
<summary><b>Recuperación</b></summary>

Si Caps Lock deja de funcionar:

- En FnCaps, elija Desactivar y restaurar teclas en el icono de la barra de menús, o haga clic en Restaurar ahora en Ajustes > General. Esto desactiva FnCaps y devuelve Caps Lock y el atajo de fuente de entrada a su estado anterior; vuelva a activar FnCaps para usarlo de nuevo.
- Si FnCaps no está en ejecución, por ejemplo tras un cierre inesperado, Caps Lock puede quedar reasignada y no hacer nada. Elimine la reasignación en Terminal y abra FnCaps de nuevo:

  ```sh
  hidutil property --set '{"UserKeyMapping":[]}'
  ```

- Si clonó este repositorio, el script elimina la reasignación y también restaura el atajo de fuente de entrada:

  ```sh
  scripts/caps-recover.sh --restore
  ```

Si Control+Space sigue sin cambiar de fuente de entrada después de cerrar FnCaps, revise Ajustes del Sistema > Teclado > Atajos de teclado > Fuentes de entrada > «Seleccionar fuente de entrada anterior». Desactivar y restaurar teclas lo devuelve a como estaba antes de FnCaps.

</details>

<details>
<summary><b>Desinstalación</b></summary>

Cierre FnCaps primero. Al cerrarla, Caps Lock y el atajo de fuente de entrada vuelven a como estaban. Después, ejecute:

```sh
brew uninstall --cask fncaps
```

O mueva `FnCaps.app` de `/Applications` a la Papelera. Para quitar también los ajustes, use `brew uninstall --zap --cask fncaps`.

</details>

<details>
<summary><b>Compilar desde el código fuente</b></summary>

```sh
swift build
scripts/build-app.sh
```

`scripts/build-app.sh` crea `build/FnCaps.app`. Firma con el certificado «FnCaps Dev Local» cuando existe y con una firma ad hoc en caso contrario. Con una firma ad hoc, macOS vuelve a pedir el permiso de accesibilidad después de cada compilación. `scripts/make-local-identity.sh` crea el certificado local.

</details>

## Contribuir

Las incidencias y las solicitudes de cambio son bienvenidas.

- **Reportar error:** abra una [incidencia](https://github.com/Seo650/FnCaps/issues) o use «Reportar error» en los ajustes de FnCaps.
- **Corregir una traducción:** La app y este README están traducidos a diez idiomas. La mayoría de las traducciones no las revisaron hablantes nativos, así que las correcciones de traducción son especialmente bienvenidas.
- **Dar una estrella:** una [estrella en GitHub](https://github.com/Seo650/FnCaps) ayuda a que otras personas encuentren FnCaps.

## Invitar a un café

FnCaps es gratuita. Sin la IA esta app no existiría, y las suscripciones de IA hace tiempo que superan lo que cuesta el café. Un café ayuda a pagar esa factura.

<a href="https://buymeacoffee.com/seo650"><img src="docs/images/readme/btn-coffee.png" alt="Buy Me a Coffee" height="48"></a>

## Licencia

MIT. Consulte [LICENSE](LICENSE).
