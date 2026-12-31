# FnCaps

[English](README.md) | [한국어](README.ko.md) | [日本語](README.ja.md) | [简体中文](README.zh-Hans.md) | [繁體中文](README.zh-Hant.md) | [Українська](README.uk.md) | [Русский](README.ru.md) | [Français](README.fr.md) | Español | [Deutsch](README.de.md)

FnCaps es una app de barra de menús para macOS pensada para quien usa tres o más fuentes de entrada y encuentra lento el cambio entre ellas.

<img src="docs/images/demo.gif" alt="macOS recorre coreano, ABC y japonés con dos pulsaciones de fn, mientras FnCaps pone coreano y japonés en fn y ABC en Caps Lock para llegar a cada uno en una pulsación, y repite lo mismo con ucraniano, ruso y ABC" width="760">

También funciona con cuatro idiomas: con dos por tecla bastan dos pulsaciones como máximo, y si asigna un atajo a un idioma, va directamente a él.

<img src="docs/images/demo-four.gif" alt="Cuatro idiomas repartidos entre fn (coreano y japonés) y Caps Lock (ABC y chino pinyin) en hasta dos pulsaciones, y luego se arrastra chino al atajo ⌥C para ir a cada uno en una pulsación con fn, Caps Lock y ⌥C" width="760">

Puede colocar hasta 6 fuentes de entrada en fn, 6 en Caps Lock y 6 en atajos asignados, hasta un total de 18.

```sh
brew install --cask Seo650/tap/fncaps
```

O descargue `FnCaps-x.y.z.dmg` desde [GitHub Releases](https://github.com/Seo650/FnCaps/releases/latest) (vea [Instalación](#instalación) y [Primer inicio](#primer-inicio) más abajo).

macOS ofrece una sola tecla que recorre todas las fuentes de entrada una tras otra. Con tres o más, hay que pulsarla una y otra vez hasta que aparezca el idioma deseado, y si se pasa de uno, hay que dar otra vuelta completa.

FnCaps reparte las fuentes de entrada entre dos teclas: fn (🌐) y Caps Lock.

- Cada tecla tiene su propia lista y cambia solo dentro de ella.
- Usted decide qué idioma va en cada tecla. Por ejemplo, el coreano y el japonés en fn y el inglés en Caps Lock.
- Una lista larga se convierte en dos listas cortas. Con las distribuciones que recomienda FnCaps, cualquier idioma está a una pulsación si usa tres, y a dos como máximo si usa cuatro, así que la escritura no se interrumpe.
- Con más idiomas, puede asignar un atajo propio a una fuente de entrada e ir directamente a ella.
- Caps Lock cambia sin retardo. Mantenga la tecla pulsada para activar o desactivar Caps Lock como siempre.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/settings-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="docs/images/settings-light.png">
  <img alt="Ajustes de «Teclas e idiomas» de FnCaps" src="docs/images/settings-light.png" width="760">
</picture>

> **Primer inicio:** al instalar con Homebrew no aparece «Abrir igualmente». Si descarga el DMG directamente, macOS pide «Abrir igualmente» en el primer inicio porque Apple no ha notarizado FnCaps. Abra Ajustes del Sistema > Privacidad y seguridad y haga clic en Abrir igualmente. Los pasos están en [Abrir igualmente](#open-anyway).

> FnCaps está en desarrollo temprano hasta la versión 1.0.

## Requisitos

- macOS 14 Sonoma o posterior, Apple silicon o Intel. Probado en macOS 27. También debería funcionar en macOS 14 a 26, pero esas versiones no se han probado. Si algo falla, abra un [issue](https://github.com/Seo650/FnCaps/issues) o use Reportar error en FnCaps.
- Permiso de accesibilidad. FnCaps lo necesita para detectar las pulsaciones de fn y Caps Lock. En macOS 27.3 o posterior, abra Ajustes del Sistema > Privacidad y seguridad > Anulación de las protecciones del sistema y las apps, haga clic en +, añada FnCaps y elija «Anular protecciones del sistema».

## Instalación

### Homebrew (recomendado)

```sh
brew install --cask Seo650/tap/fncaps
```

Si Homebrew le pregunta si confía en este cask, pulse `y`.

Al instalar con Homebrew se elimina el atributo de cuarentena (quarantine) de macOS de `FnCaps.app`, así que no aparece «Abrir igualmente».

### GitHub Releases

1. Descargue el archivo `FnCaps-x.y.z.dmg` más reciente desde [Releases](https://github.com/Seo650/FnCaps/releases/latest).
2. Ábralo.
3. Arrastre `FnCaps.app` a la carpeta `Applications`.

## Primer inicio

<a id="open-anyway"></a>

### Abrir igualmente

Si instaló FnCaps con Homebrew, puede omitir esta sección. Si descargó el DMG directamente, FnCaps está firmada con su propio certificado y Apple no la ha notarizado, así que macOS pide «Abrir igualmente» en el primer inicio. Después, FnCaps se abre con normalidad.

1. Abra FnCaps (o el DMG, si macOS lo bloquea). macOS indica que no puede verificarlo. Haga clic en Aceptar.
2. Abra Ajustes del Sistema > Privacidad y seguridad.
3. En Seguridad, haga clic en Abrir igualmente.
4. Introduzca su contraseña o use Touch ID y, después, haga clic en Abrir.

El botón Abrir igualmente aparece solo después de un inicio bloqueado y permanece alrededor de una hora. Si ya no está, abra FnCaps de nuevo. Si prefiere la línea de comandos, esto elimina el bloqueo:

```sh
xattr -dr com.apple.quarantine /Applications/FnCaps.app
```

### Configuración

Al abrirse, FnCaps le guía por el permiso de accesibilidad y la distribución de las teclas. FnCaps necesita el permiso para detectar las pulsaciones de fn y Caps Lock. Puede cambiar todo más adelante en los ajustes de FnCaps.

En macOS 27.3 o posterior, FnCaps no aparece por sí sola en la lista. Abra Ajustes del Sistema > Privacidad y seguridad > Anulación de las protecciones del sistema y las apps, haga clic en +, elija FnCaps en «Solicitudes recientes» y luego elija a la izquierda «Anular protecciones del sistema» (no «Seleccionar apps»). En la hoja desplegada, haga clic en «Aceptar» en cada fila y luego en «Permitir anular las protecciones del sistema y las apps» (contraseña o Touch ID). En macOS 14 a 27.2, active FnCaps en la lista de Accesibilidad.

## Actualizaciones

FnCaps busca una versión nueva una vez al día. Para instalarla, abra los ajustes de FnCaps, vaya a Acerca de FnCaps y haga clic en Actualizar. No se instala nada hasta que haga clic en Actualizar. Los usuarios de Homebrew actualizan de la misma forma.

Las actualizaciones conservan el permiso de accesibilidad, porque cada versión está firmada con el mismo certificado.

## Qué envía FnCaps

FnCaps no registra lo que escribe. Se conecta a Internet en dos casos.

- Comprobación de actualizaciones: una vez al día, FnCaps pide a la API de GitHub la última versión. La solicitud incluye la versión de la app y nada más sobre usted.
- Reportar error: no se envía nada hasta que haga clic en Enviar. Un informe contiene su mensaje, su correo si lo indica, las versiones de la app y de macOS, el modelo de Mac, el tipo de teclado, sus ajustes de FnCaps, sus fuentes de entrada, el registro de actividad reciente y un número de instalación aleatorio que solo se usa para el límite diario. No contiene lo que escribe, números de serie ni otros identificadores del dispositivo. Puede leer todo antes de enviarlo. Los informes se guardan en un repositorio privado que solo el desarrollador puede leer.
- Límites de informes: cinco informes al día por instalación y cinco por minuto desde una misma dirección de red.

## Limitaciones conocidas

- Campos de contraseña: macOS mantiene los campos de contraseña en inglés, así que FnCaps no cambia de idioma ahí, y mantener pulsada Caps Lock no activa Bloqueo Mayúsculas.
- Control+Space: no cambia de fuente de entrada mientras FnCaps está activada. Vuelve a funcionar al desactivar o cerrar FnCaps.
- Indicador de idioma: al pulsar las teclas rápido, el pequeño indicador que macOS muestra junto al cursor puede mostrar un idioma distinto del que se está usando. La barra de menús muestra el correcto.
- Distribución inglesa: FnCaps trata ABC y U.S. como inglés. ABC – AZERTY y ABC – QWERTZ cuentan como francés y alemán.
- Karabiner-Elements y gksdud: estas apps cambian las mismas teclas. Una regla de Karabiner que use `caps_lock` toma la tecla antes de que FnCaps la vea. FnCaps muestra un aviso mientras una de ellas está en ejecución.
- Sin probar, se espera que funcione: desconectar y volver a conectar un teclado externo, macOS 14 a 26 y Macs distintos de un MacBook Air con Apple silicon.

## Recuperación

Si Caps Lock deja de funcionar:

- En FnCaps, elija Restaurar teclas en el icono de la barra de menús, o haga clic en Restaurar ahora en Ajustes > General. Esto devuelve Caps Lock y el atajo de fuente de entrada a como estaban antes de FnCaps.
- Si FnCaps no está en ejecución, por ejemplo tras un cierre inesperado, Caps Lock puede quedar reasignada y no hacer nada. Elimine la reasignación en Terminal y abra FnCaps de nuevo:

  ```sh
  hidutil property --set '{"UserKeyMapping":[]}'
  ```

- Si clonó este repositorio, el script elimina la reasignación y también restaura el atajo de fuente de entrada:

  ```sh
  scripts/caps-recover.sh --restore
  ```

Si Control+Space sigue sin cambiar de fuente de entrada después de cerrar FnCaps, revise Ajustes del Sistema > Teclado > Atajos de teclado > Fuentes de entrada > «Seleccionar fuente de entrada anterior». Restaurar teclas lo devuelve a como estaba antes de FnCaps.

## Desinstalación

Cierre FnCaps primero. Al cerrarla, Caps Lock y el atajo de fuente de entrada vuelven a como estaban. Después, ejecute:

```sh
brew uninstall --cask fncaps
```

O mueva `FnCaps.app` de `/Applications` a la Papelera. Para quitar también los ajustes, use `brew uninstall --zap --cask fncaps`.

## Compilar desde el código fuente

```sh
swift build
scripts/build-app.sh
```

`scripts/build-app.sh` crea `build/FnCaps.app`. Firma con el certificado «FnCaps Dev Local» cuando existe y con una firma ad hoc en caso contrario. Con una firma ad hoc, macOS vuelve a pedir el permiso de accesibilidad después de cada compilación. `scripts/make-local-identity.sh` crea el certificado local.

## Contribuir

Las incidencias y las solicitudes de cambio son bienvenidas. La app y este README están traducidos a diez idiomas. La mayoría de las traducciones no las revisaron hablantes nativos, así que las correcciones de traducción son especialmente bienvenidas.

## Licencia

MIT. Consulte [LICENSE](LICENSE).
