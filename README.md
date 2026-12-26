# ModT wich minero (By Sir_Winlix)

Este es un fork independiente centrado en la interfaz de usuario de
[DevilXD/TwitchDropsMiner](https://github.com/DevilXD/TwitchDropsMiner).
Se han renovado los temas claro y oscuro, mejorado la legibilidad de los estados y el
progreso, añadido un resumen en tiempo real de las conexiones WebSocket y un inventario
con búsqueda, suavizado la reorganización del inventario al desplazarse o cambiar el
tamaño de la ventana, reorganizado la configuración y adaptado las tarjetas de recompensas
al ancho disponible. Se conserva el comportamiento original de minería. La licencia MIT
del proyecto original y su aviso de derechos de autor se mantienen en `LICENSE`.

Esta aplicación te permite conseguir drops de Twitch por tiempo mientras estás ausente,
sin tener que preocuparte por cambiar de canal cuando el que estás viendo se desconecta,
reclamar los drops ni recibir el propio flujo de vídeo. Así ahorras ancho de banda y
complicaciones.

### Cómo funciona

Cada cierto tiempo, la aplicación simula que está viendo un canal consultando sus
metadatos; esto basta para avanzar el progreso de los drops. Así se evita por completo
descargar el vídeo y el audio del canal. Para mantener actualizado el estado (EN LÍNEA o
DESCONECTADO) de los canales, se establece una conexión WebSocket que recibe eventos
cuando los canales se conectan o desconectan, así como actualizaciones del número de
espectadores.

### Características

- Obtén drops sin reproducir el canal: ahorra ancho de banda.
- Listas de prioridad y exclusión de juegos para centrarte en lo que quieras conseguir,
  en el orden que prefieras, e ignorar lo que no te interese.
- Conexión WebSocket fragmentada que permite seguir hasta `199` canales a la vez.
- Detección automática de campañas de drops según las cuentas vinculadas (debes vincular
  las cuentas manualmente en la [página de campañas](https://www.twitch.tv/drops/campaigns)).
- Validación de las etiquetas del canal y de la campaña para evitar intentar conseguir
  drops en canales que no pueden otorgarlos.
- Cambio automático de canal cuando el que se está viendo se desconecta o cuando se
  conecta un canal con un juego de mayor prioridad.
- La sesión de inicio de sesión se guarda en un archivo de cookies para que no tengas que
  iniciar sesión cada vez.
- La minería se inicia automáticamente cuando aparecen campañas nuevas y se detiene
  cuando se han conseguido todos los drops disponibles.

### Uso

- Descarga y descomprime [la última versión](https://github.com/Sir-Winlix/Mod-Twich-minero/releases).
  Se recomienda mantenerla en la carpeta incluida en el archivo.
- Ejecuta la aplicación e inicia sesión o conecta el minero a tu cuenta de Twitch mediante
  el formulario de inicio de sesión.
- Cuando hayas iniciado sesión, la aplicación obtendrá una lista de las campañas y los
  juegos disponibles para conseguir drops. Selecciona los juegos que quieras y añádelos a
  la lista de prioridad de la pestaña **Configuración**; después pulsa **Recargar** para
  empezar. La aplicación buscará los canales compatibles y comenzará a conseguir drops.
  También puedes cambiar de canal manualmente cuando lo necesites.
- Si quieres que el minero intente conseguir cualquier drop disponible, además de los
  juegos de tu lista de prioridad, usa el ajuste **Modo de prioridad** para elegir el
  orden de los demás juegos.
- Vincula tu cuenta de Twitch con las cuentas de los juegos en la
  [página de campañas](https://www.twitch.tv/drops/campaigns) para habilitar más juegos.

### Capturas

Las siguientes capturas muestran la interfaz del proyecto original y no reflejan el tema
actualizado de este fork.

![Pantalla principal](https://user-images.githubusercontent.com/4180725/164298155-c0880ad7-6423-4419-8d73-f3c053730a1b.png)
![Inventario](https://user-images.githubusercontent.com/4180725/164298315-81cae0d2-24a4-4822-a056-154fd763c284.png)
![Configuración](https://user-images.githubusercontent.com/4180725/164298391-b13ad40d-3881-436c-8d4c-34e2bbe33a78.png)

### Avisos

> [!WARNING]
> Debido a cómo Twitch gestiona el progreso de los drops, ver un canal en el navegador
> (o por cualquier otro medio) con la misma cuenta que está usando el minero suele hacer
> que funcione incorrectamente: puede mostrar un progreso falso y quedarse atascado en el
> drop actual.
> 
> Por ello, no se recomienda usar la misma cuenta para ver otros canales mientras el
> minero está activo.

> [!CAUTION]
> Las cookies persistentes se guardan en el archivo `cookies.jar`. La información de
> autorización (inicio de sesión) se recupera de ese archivo en cada ejecución. Guarda
> bien el archivo de cookies: la información que contiene podría permitir que otra
> persona acceda a tu cuenta de Twitch, incluso sin conocer tu contraseña.

> [!IMPORTANT]
> Al iniciar sesión correctamente en la aplicación, Twitch podría enviarte un correo de
> aviso de «Nuevo inicio de sesión». Es normal; puedes comprobar que proceda de tu propia
> dirección IP. Durante el inicio de sesión, la aplicación se identifica ante Twitch como
> el navegador «Chrome».

> [!NOTE]
> El temporizador de tiempo restante cuenta siempre un minuto y luego se detiene. Solo se
> reinicia cuando la aplicación vuelve a calcular el tiempo restante. Twitch puede
> informar del progreso del drop en cualquier momento, pero el nuevo cálculo se realiza
> como máximo 20 segundos después de que el temporizador llegue a cero. La cuenta atrás
> de los segundos es solo aproximada: no representa ni afecta a la velocidad real de
> obtención de drops. Las variaciones se deben a que Twitch a veces no informa del
> progreso o informa del progreso de otro drop; la aplicación contempla ambos casos.

> [!NOTE]
> El código fuente requiere Python 3.10 o posterior.

### Notas sobre la versión para Windows

- Para distribuir la aplicación como un ejecutable portátil, se empaqueta con PyInstaller
  en un archivo `EXE`. Algunos antivirus (incluido Windows Defender) podrían detectar el
  ejecutable como un troyano, ya que otras personas han usado PyInstaller para empaquetar
  código Python malicioso. Estas detecciones pueden ignorarse de forma segura. Si no
  confías en el ejecutable, instala Python y ejecuta la aplicación desde el código fuente.
- El ejecutable usa la carpeta `%TEMP%` para guardar temporalmente los archivos de
  ejecución que no necesitan estar a la vista (como el código compilado y las
  traducciones). Los archivos persistentes se guardan en la carpeta del ejecutable.
- La función de inicio automático se implementa mediante una entrada en la clave de
  inicio automático del registro del usuario actual (`HKCU`). Solo se modifica al activar
  o desactivar la opción correspondiente. Si mueves la aplicación a otra carpeta, el
  inicio automático dejará de funcionar hasta que desactives y vuelvas a activar la
  opción.

### Notas sobre la versión para Linux

- La aplicación para Linux se compila y distribuye en dos formatos portátiles: [AppImage](https://appimage.org/)
  y [PyInstaller](https://pyinstaller.org/).
- No hay grandes diferencias entre ambos formatos, aunque recomendamos AppImage.
- La aplicación debería funcionar directamente en cualquier distribución moderna que
  disponga de `glibc>=2.35` y de un servidor gráfico operativo.
- Se espera que todas las funciones se comporten en Linux igual que en Windows. Si
  encuentras algún problema, [abre una incidencia](https://github.com/DevilXD/TwitchDropsMiner/issues/new).
- La versión para Linux ocupa bastante más que la de Windows porque incluye la biblioteca
  `gtk3` y sus dependencias, necesarias para ofrecer compatibilidad adecuada con la
  bandeja del sistema y las notificaciones.
- Como alternativa a la versión nativa para Linux, puedes ejecutar la versión de Windows
  mediante [Wine](https://www.winehq.org/). Funciona muy bien.

### Notas sobre la versión para macOS

- La versión para macOS se empaqueta con PyInstaller como una aplicación independiente
  `.app` y se distribuye en un archivo ZIP.
- Como la aplicación no está firmada con un certificado de pago de Apple Developer,
  **macOS Gatekeeper la bloqueará la primera vez que la ejecutes** con el mensaje «La
  aplicación está dañada y no se puede abrir».
  - **Para solucionarlo**: abre Terminal en la carpeta de la aplicación (o navega hasta
    ella con `cd ruta/a/la/carpeta`) y ejecuta
    `xattr -cr Twitch Drops Miner (by DevilXD).app`. También puedes escribir `xattr -cr `
    (asegúrate de dejar un espacio al final), arrastrar el archivo
    `Twitch Drops Miner (by DevilXD).app` a la ventana de Terminal para completar la
    ruta y pulsar Intro.
- Los archivos persistentes (como `cookies.jar`, `settings.json`, `lock.file` y la
  carpeta `cache`) se guardan dentro del paquete de la aplicación, en
  `Twitch Drops Miner (by DevilXD).app/Contents/MacOS`. Para acceder a ellos, haz clic
  derecho en la aplicación y selecciona **Mostrar contenido del paquete**.

### Uso avanzado

Si te interesa ejecutar desde el código fuente la versión más reciente de la rama
principal o crear tu propio ejecutable, consulta la página de la wiki que explica cómo
hacerlo: https://github.com/DevilXD/TwitchDropsMiner/wiki/Setting-up-the-environment,-building-and-running

### Ayuda

Si tienes algún problema con el minero:

- Consulta la [guía de solución de problemas](https://github.com/DevilXD/TwitchDropsMiner/wiki/Troubleshooting),
  donde se explican algunos problemas habituales.
- [Busca en las incidencias existentes](https://github.com/DevilXD/TwitchDropsMiner/issues?q=sort%3Aupdated-desc%20is%3Aissue)
  para comprobar si alguien ya ha informado del mismo problema.
- Si aún no se ha informado, puedes abrir una incidencia nueva y describir el problema.

### Objetivos del proyecto

Twitch Drops Miner (TDM, por sus siglas en inglés) se diseñó con unos objetivos
sencillos:

- Centrado en los Twitch Drops; el nombre lo dice: para eso se creó.
- Fácil de usar para cualquier persona. Incluye una interfaz gráfica clara y se
  distribuye como un ejecutable listo para usar, sin necesidad de tener Python instalado.
- Diseñado como una herramienta auxiliar que se inicia con el PC, permanece en segundo
  plano durante el día y se cierra al apagar el equipo. Se considera suficiente que pueda
  funcionar al menos 24 horas seguidas sin errores.
- Requiere poca atención durante su funcionamiento: basta con comprobar una o dos veces
  al día que todo vaya bien.
- Respeta el servicio subyacente: las interacciones con Twitch se limitan a las mínimas
  necesarias para un funcionamiento fiable, como las que realizaría un usuario cuidadoso.

TDM no está pensado para:

- Conseguir puntos del canal: la aplicación se ocupa únicamente de los drops.
- Conseguir elementos distintos de Twitch Drops. No se añadirá compatibilidad con sitios
  externos aleatorios que también dependan de ver canales de Twitch.
- Funcionar sin supervisión. En el peor de los casos dejará de funcionar y, con suerte,
  te darás cuenta.
- Mantener una disponibilidad del 100 %. Por su naturaleza, es normal que de vez en
  cuando se produzcan errores fatales.
- Ejecutarse en un servidor remoto como minero permanente las 24 horas.
- Gestionar más de una cuenta.
- Conseguir drops de campañas para las que la cuenta gestionada no esté vinculada.

Por este motivo, es poco probable que se añadan funciones como:

- Poder ejecutarlo sin interfaz gráfica o solo con una consola.
- Reiniciarlo automáticamente cuando se produzca un error.
- Compatibilidad con Docker u otras formas de implementación remota.
- Gestionar más de una cuenta.
- Conseguir drops de campañas para las que la cuenta gestionada no esté vinculada.
- Cualquier función que aumente la carga de procesamiento que la aplicación genera en
  el sitio.
- Sistemas de notificaciones adicionales (correo electrónico, webhook, etc.) más allá
  de los que ya están implementados.

Es muy probable que estas funciones no se implementen nunca. Si corresponde, puedes
buscar incidencias existentes y comentar tu opinión sobre el tema. De lo contrario, la
mayoría de las nuevas incidencias que contradigan estos objetivos se cerrarán y se
redirigirá a quien las haya creado a este párrafo.

Para obtener más contexto sobre estos objetivos, consulta las incidencias
[n.º 161](https://github.com/DevilXD/TwitchDropsMiner/issues/161),
[#105](https://github.com/DevilXD/TwitchDropsMiner/issues/105) y
[#84](https://github.com/DevilXD/TwitchDropsMiner/issues/84).

### Créditos

<!---
Nota: Los créditos de las traducciones se ordenan alfabéticamente según el nombre en
inglés del idioma. Al añadir una entrada, colócala en el lugar correspondiente de la
segunda sección. Los créditos que no estén relacionados con traducciones deben añadirse
a la primera sección.

Nota: Mantén cada crédito en su propia viñeta para que Markdown se muestre correctamente
en GitHub. Deja una sola línea vacía al final del archivo.
-->

- @guihkx - Por el script de CI, su mantenimiento y todo lo relacionado con las compilaciones para Linux.
- @kWAYTV - Por implementar el tema oscuro.
- @crocchetto - Por la adaptación para macOS.

- @Bamboozul - Por la traducción completa al árabe (العربية).
- @Suz1e - Por la traducción completa al chino simplificado (简体中文) y sus revisiones.
- @wwj010, @zhangminghao1989, @Self4215 - Por las correcciones y revisiones de la traducción al chino simplificado (简体中文).
- @Ricky103403 - Por la traducción completa al chino tradicional (繁體中文).
- @LusTerCsI - Por las correcciones y revisiones de la traducción al chino tradicional (繁體中文).
- @nwvh - Por la traducción completa al checo (Čeština).
- @Kjerne - Por la traducción completa al danés (Dansk).
- @lmdpocus - Por la traducción completa al neerlandés (Nederlandse).
- @Rensoraa - Por las correcciones y revisiones de la traducción al neerlandés tradicional (Nederlandse).
- @roobini-gamer - Por la traducción completa al francés (Français).
- @Calvineries - Por las revisiones de la traducción al francés (Français).
- @ThisIsCyreX - Por la traducción completa al alemán (Deutsch).
- @Nagyhoho1234 - Por la traducción completa al húngaro (Magyar).
- @Eriza-Z - Por la traducción completa al indonesio.
- @casungo - Por la traducción completa al italiano (Italiano).
- @ShimadaNanaki - Por la traducción completa al japonés (日本語).
- @biroman - Por la traducción completa al noruego (Norsk).
- @Patriot99 - Por la traducción al polaco (Polski) y sus revisiones (en colaboración con @DevilXD).
- @zarigata - Por la traducción completa al portugués (Português).
- @Sergo1217 - Por la traducción completa al ruso (Русский).
- @kilroy98, @flamesv - Por las correcciones y revisiones de la traducción al ruso (Русский).
- @Shofuu - Por la traducción completa al español (Español) y sus revisiones.
- @Forero-0 - Por las revisiones de la traducción al español (Español).
- @alikdb - Por la traducción completa al turco (Türkçe).
- @DogancanYr, @Elderly-Emre, @Hweord - Por las correcciones y revisiones de la traducción al turco (Türkçe).
- @Nollasko - Por la traducción completa al ucraniano (Українська) y sus revisiones.
- @kilroy98 - Por las correcciones y revisiones de la traducción al ucraniano (Українська).
