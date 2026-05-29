# 🎵 AuraMusic - Modern Flutter Music Player

¡Bienvenido a **AuraMusic**! Un reproductor de música moderno, inmersivo y de alta fidelidad desarrollado en **Flutter**. El proyecto destaca por una interfaz oscura premium enriquecida con componentes translúcidos (*glassmorphism*), sombras neón que brillan al ritmo de la carátula activa y un fondo con desenfoque dinámico (*Backdrop Blur*).

Este proyecto cuenta con un doble motor de reproducción que permite tanto la transmisión en streaming de canciones en la nube como el escaneo físico nativo del almacenamiento del dispositivo.

---

## 🚀 Características Principales

*   **🎧 Reproductor Inmersivo (`PlayerScreen`)**: Pantalla completa con efectos visuales dinámicos que se adaptan a la paleta de colores de la carátula activa, barra de tiempo interactiva de precisión y controles multimedia (Shuffle, saltar de pista, y bucles personalizados).
*   **📂 Biblioteca Inteligente (`LibraryScreen`)**: Pestañas superiores deslizantes para ver tus canciones **Locales** físicas, tus pistas marcadas como **Favoritos** y tus **Playlists** personalizadas.
*   **✏️ Organizador de Playlists**: Diálogo dinámico de creación, eliminación rápida y un editor de arrastrar y soltar (*drag-and-drop*) para reordenar la lista en caliente.
*   **🎛️ Ecualizador de 5 Bandas**: Modifica los decibelios en cinco frecuencias clave (`60Hz` a `300Hz`) de forma manual o selecciona preajustes optimizados (*Normal, Pop, Rock, Jazz, Bass Boost, Electronic*).
*   **⚙️ Perfil y Aura Premium**: Sistema persistente de perfiles de usuario y una pantalla de facturación integrada para adquirir de por vida la membresía Premium (desbloqueando audio HD lossless).
*   **🧹 Limpieza Inteligente**: Botón de borrado de caché seguro que libera almacenamiento interno borrando carátulas web cargadas en memoria, protegiendo tus favoritos y listas creadas.

---

## 📂 Estructura del Proyecto

El código fuente del proyecto está organizado de manera limpia y modular bajo buenas prácticas de arquitectura en Flutter:

```
auramusic/
├── android/                 # Código nativo para la plataforma Android
├── ios/                     # Código nativo para la plataforma iOS
├── assets/                  # Logotipo y recursos visuales de la aplicación
├── lib/                     # Directorio principal del código fuente en Dart
│   ├── models/              # Modelos de datos y esquemas (Song, Playlist)
│   ├── providers/           # Controladores de estado reactivo (Player, Library, User)
│   ├── screens/             # Vistas y pantallas del sistema (Home, EQ, Library, Player, etc.)
│   ├── services/            # Servicios de audio y escaneo nativo del Media Store
│   ├── theme/               # Paleta de colores oscuros, tipografías y estilos generales (AppTheme)
│   ├── widgets/             # Componentes de UI reutilizables (MiniPlayer, SongTile, GlassContainer)
│   └── main.dart            # Punto de entrada de la aplicación
├── pubspec.yaml             # Archivo de dependencias y configuración del proyecto
├── Manual_de_Usuario.md     # Manual detallado paso a paso para el usuario final
└── Flujo_de_Interaccion.md  # Diagrama de flujo de interacción y navegación simplificado
```

---

## 🛠️ Instrucciones de Instalación y Despliegue

Para ejecutar este proyecto de forma local en tu computadora, sigue estos sencillos pasos:

### 1. Requisitos Previos
*   Tener instalado el **SDK de Flutter** (versión `3.6.0` o superior). Puedes verificarlo ejecutando:
    ```bash
    flutter --version
    ```
*   Tener un emulador configurado o un dispositivo móvil físico conectado con la depuración USB activa.

### 2. Descargar Dependencias
Abre una consola de comandos en el directorio raíz del proyecto y ejecuta:
```bash
flutter pub get
```

### 3. Ejecución del Proyecto
*   **Modo Pruebas (Debug)**: Ejecuta el siguiente comando para levantar la aplicación en el dispositivo conectado:
    ```bash
    flutter run
    ```
*   **Compilar versión ejecutable (Android APK)**: Para generar la aplicación optimizada para instalar en dispositivos físicos Android:
    ```bash
    flutter build apk --release
    ```
*   **Ejecución en entorno Web**:
    ```bash
    flutter run -d chrome
    ```

---

## 📘 Guías Adicionales

El proyecto cuenta con dos guías complementarias exhaustivas ubicadas en la raíz para facilitar su entendimiento y calificación:
*   📖 **[Manual de Usuario](Manual_de_Usuario.md)**: Explicación paso a paso de cada pantalla con ejemplos prácticos y soluciones a problemas comunes.
*   🗺️ **[Guía de Flujo de Interacción](Flujo_de_Interaccion.md)**: Diagrama de flujo simplificado en Mermaid que representa la lógica de navegación y reproducción del sistema.
