# Eco

Grabadora minimalista para Windows 11 que captura el micrófono y el audio del sistema (WASAPI loopback) en archivos WAV. Está escrita en Rust con Tauri v2 y una interfaz estática en HTML, CSS y JavaScript, sin npm ni paso de compilación para el frontend.

<p align="center">
  <img src="docs/screenshots/grabar.png" alt="Pantalla Grabar en reposo" width="300">
  <img src="docs/screenshots/grabando.png" alt="Pantalla Grabar durante una grabación" width="300">
</p>

## Funciones

- **Fuentes y dispositivos**: micrófono y audio del sistema se activan por separado, y cada uno permite elegir el dispositivo de entrada o de salida (loopback).
- **Modos de salida**: *Separado* (una pista por fuente), *Mezcla* (un solo archivo con ambas) o *Ambos*.
- **Formatos WAV**: 16 bits, 24 bits o 32 bits en coma flotante.
- **Voz automática (AGC)**: sube la ganancia del micrófono solo mientras hay voz, útil con micrófonos flojos.
- **Limitador**: techo de −1 dBFS en las pistas separadas, para evitar recortes duros con ganancias altas.
- **Prioridad de voz en la mezcla**: al mezclar, el audio del sistema baja mientras se detecta voz en el micrófono. Las pistas separadas no se modifican.
- **Aviso del volumen del micrófono de Windows**: la app lee el volumen y el silencio del dispositivo de captura elegido y avisa si es probable que la señal salga baja.
- **Biblioteca con forma de onda**: lista las grabaciones, permite reproducirlas, renombrarlas, mostrarlas en el Explorador y enviarlas a la Papelera.
- **Bandeja con widget**: clic izquierdo en el ícono abre un panel pequeño con el estado y los controles; clic derecho abre el menú.
- **Píldora flotante**: ventana opcional siempre visible mientras se graba.
- **Inicio con Windows** y opción de cerrar a la bandeja.
- **Atajos globales configurables**: por defecto `Ctrl+Alt+R` inicia o detiene y `Ctrl+Alt+P` pausa o reanuda.

<p align="center">
  <img src="docs/screenshots/widget-bandeja.png" alt="Widget de la bandeja grabando" width="260">
  <img src="docs/screenshots/widget-claro.png" alt="Widget de la bandeja en tema claro" width="260">
  <img src="docs/screenshots/pildora.png" alt="Píldora flotante" width="200">
</p>
<p align="center">
  <img src="docs/screenshots/ajustes-bandeja.png" alt="Ajustes: ventana y bandeja" width="300">
</p>

## Descarga

Descarga `Eco.exe` desde la sección [Releases](https://github.com/EndingVE/Eco-Windows-Recorder/releases). Es un único ejecutable, sin instalador. Requiere WebView2, que ya viene incluido en Windows 11.

## Dónde guarda los datos

- **Grabaciones**: `Music\Eco` dentro de tu carpeta de usuario (se puede cambiar en Ajustes). Cada sesión crea una carpeta `Eco AAAA-MM-DD HH-MM-SS` con `Microfono.wav`, `Sistema.wav` y/o `Mezcla.wav` según el modo, más un `session.json`.
- **Ajustes**: `%APPDATA%\Eco\settings.json` y `%APPDATA%\Eco\app-prefs.json`.

## Compilar desde el código

Necesitas Windows 11 y [Rust](https://rustup.rs) estable. No hace falta Node.js ni npm: la carpeta `ui/` se incrusta tal cual en el ejecutable.

```bash
./build.sh
```

El script ejecuta `cargo build --release --features custom-protocol` dentro de `src-tauri/` y copia el resultado a `dist/Eco.exe`. El equivalente manual:

```bash
cd src-tauri
cargo build --release
```

El binario queda en `src-tauri/target/release/eco.exe`. Para verificar:

```bash
cd src-tauri
cargo clippy --release --workspace --all-targets -- -D warnings
cargo test --release --workspace
```

## Estructura del proyecto

```
build.sh                 Compila en release y deja dist/Eco.exe
CONTRACT.md              Contrato entre interfaz y backend (comandos, eventos, ajustes)
ui/                      Frontend estático (HTML, CSS, JS) y mock para probar sin Tauri
src-tauri/               Aplicación Tauri (bandeja, widget, píldora, atajos, preferencias)
src-tauri/eco-audio/     Crate del motor de audio: captura, loopback, DSP, WAV, biblioteca
src-tauri/examples/      Sondas de consola (probe, mic_probe)
tools/ui-tests/          Scripts Node con Edge headless que prueban la interfaz contra el mock
docs/screenshots/        Capturas de este README
```

Los scripts de `tools/ui-tests/` son opcionales. Usan Edge instalado (se puede indicar otra ruta con `EDGE_PATH`) y requieren una versión reciente de Node.js (usan `WebSocket` global); las capturas se escriben en `tools/ui-tests/out/` o en la ruta de `ECO_SHOTS_DIR`.

## Limitaciones conocidas

- Solo exporta WAV.
- Windows coloca los íconos de bandeja nuevos en el menú de desbordamiento (`^`); para tenerlo siempre visible hay que arrastrarlo a la barra de tareas la primera vez.
- Con escalas de pantalla distintas de 100 % solo se ha probado la geometría de las ventanas mediante tests, no con una sesión real.

## Licencia

[MIT](LICENSE)

## Autor

Desarrollado por [Stefano Aracena](https://aracena.dev) — [Servicios de Ingeniería e IA](https://aracena.dev/servicios/).
