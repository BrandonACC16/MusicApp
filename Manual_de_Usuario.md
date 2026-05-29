# 🎵 Manual de Usuario - AuraMusic
¡Bienvenido a **AuraMusic**! Un reproductor de música moderno, elegante y de alta fidelidad diseñado en Flutter. Este manual te guiará paso a paso para que aproveches al máximo todas las funciones y logres una experiencia sonora premium.

---

## 📌 1. Descripción General de la Aplicación

**AuraMusic** combina un diseño visualmente impactante con un rendimiento de vanguardia. La aplicación cuenta con una interfaz inmersiva basada en una estética oscura enriquecida, efectos de resplandor neón, contenedores traslúcidos (*glassmorphism*) y transiciones fluidas.

### Características Principales:
*   **Doble Motor de Reproducción**: Soporte para streaming de alta velocidad de música remota y escaneo nativo de archivos de música locales del dispositivo.
*   **Biblioteca Inteligente**: Pestañas dedicadas para tus archivos locales, canciones marcadas como favoritas y listas de reproducción personalizadas.
*   **Organización Avanzada de Playlists**: Posibilidad de reordenar tus canciones mediante arrastrar y soltar (*drag-and-drop*) y eliminar pistas fácilmente en caliente.
*   **Ecualizador Profesional**: Ecualizador de 5 bandas integrado con preajustes para diferentes géneros musicales.
*   **Perfil & Membresía Premium**: Personalización de tu cuenta y una opción de suscripción de pago único para habilitar el sonido de ultra alta fidelidad y soporte prioritario.

---

## 💻 2. Requisitos del Sistema

Para asegurar el correcto funcionamiento de **AuraMusic**, tu dispositivo debe cumplir con los siguientes requisitos mínimos:

| Sistema Operativo | Versión Mínima | Permisos Requeridos |
| :--- | :--- | :--- |
| **Android** | Android 5.0 (Lollipop - API 21) o superior | Acceso a archivos de audio (`READ_MEDIA_AUDIO` en Android 13+; `READ_EXTERNAL_STORAGE` en versiones anteriores) |
| **iOS** | iOS 12.0 o superior | Permiso estándar de la galería multimedia si aplica |
| **Web** | Navegador moderno (Chrome, Firefox, Safari, Edge) | Conectividad a Internet estable |

> [!NOTE]
> Las canciones precargadas y las carátulas se transmiten desde servidores en la nube, por lo que se requiere una conexión activa a internet (Wi-Fi o Datos Móviles). La reproducción de música local de tu dispositivo funciona 100% offline.

---

## 📥 3. Instalación (Desarrolladores y Pruebas)

Si eres desarrollador o estás probando la aplicación de forma local, sigue estos pasos para su despliegue:

1.  **Requisitos Previos**: Asegúrate de tener instalado el SDK de Flutter (versión `3.6.0` o superior).
2.  **Obtener Dependencias**: Abre una terminal en la carpeta raíz del proyecto (`auramusic - copia`) y ejecuta:
    ```bash
    flutter pub get
    ```
3.  **Ejecutar la App**:
    *   Para probar en modo **Debug** en un emulador o dispositivo físico conectado:
        ```bash
        flutter run
        ```
    *   Para compilar un instalador ejecutable de producción para **Android**:
        ```bash
        flutter build apk --release
        ```
    *   Para compilar o ejecutar en **Web**:
        ```bash
        flutter run -d chrome
        ```

---

## 📱 4. Pantallas y Funciones Explicadas Paso a Paso

### 🏠 A. Pantalla de Inicio (HomeScreen)
Es la primera pantalla que verás al abrir AuraMusic. Diseñada para ofrecerte un acceso rápido e intuitivo a tu música.
1.  **Logotipo con Degradado**: En la esquina superior izquierda se muestra el logo de AuraMusic con un elegante degradado de color morado a cian.
2.  **Configuraciones**: El botón de engranaje (⚙️) en la esquina superior derecha te lleva a los ajustes generales de la app.
3.  **Carrusel "Top Songs"**: Una selección horizontal de las canciones más populares. Desliza lateralmente para explorar y toca cualquier portada para empezar a escuchar.
4.  **Carrusel "Jump Back In"**: Recomendaciones para reanudar tus escuchas recientes rápidamente.
5.  **Lista "Todas las canciones"**: Lista vertical con el catálogo completo disponible. Cada canción se presenta en una tarjeta que incluye su carátula, título, artista y duración.
    *   **Acción Rápida**: Toca el icono de corazón en cada fila para guardarla directamente en tu lista de favoritos.

---

### 🎵 B. Mini Reproductor Flotante
Una de las mejores comodidades de la app. Es una barra flotante compacta y translúcida que aparece en la parte inferior sobre la barra de navegación.
*   **Persistencia**: Se mantiene visible mientras navegas por otras pantallas (como la búsqueda o tu biblioteca).
*   **Controles Rápidos**: Muestra la carátula pequeña, título, artista y un botón de Reproducir/Pausa.
*   **Acceso Completo**: Da un toque en cualquier parte de la barra flotante para deslizar hacia arriba el reproductor de pantalla completa.

---

### 🎧 C. Pantalla del Reproductor Principal (PlayerScreen)
La experiencia inmersiva total de AuraMusic.
1.  **Fondo de Arte Dinámico**: El fondo de la pantalla se crea aplicando un desenfoque de movimiento suavizado (*Backdrop Blur*) sobre la carátula de la canción activa.
2.  **Carátula y Efecto Glow**: La portada del álbum se muestra en el centro con esquinas redondeadas y una sombra difusa que brilla con el tono dominante de la canción.
3.  **Metadatos de la Pista**: Muestra el nombre de la canción en fuente grande y el artista debajo. Al lado derecho cuenta con un corazón interactivo para marcar favoritos.
4.  **Barra de Tiempo y Progreso**: Un control deslizante de alta precisión. Arrastra el círculo indicador para navegar a cualquier segundo de la canción. Debajo muestra el tiempo transcurrido (ej. `01:45`) y el tiempo total restante (ej. `03:26`).
5.  **Controles Multimedia de Alta Fidelidad**:
    *   🔀 **Shuffle (Aleatorio)**: Toca para reproducir la lista actual en orden aleatorio (el botón se iluminará en morado cuando esté activo).
    *   ⏮️ **Anterior**: Regresa al inicio de la canción o salta a la pista anterior.
    *   ⏸️/▶️ **Reproducir/Pausar**: Un botón circular de alto contraste en el centro para detener o reanudar el sonido al instante.
    *   ⏭️ **Siguiente**: Pasa a la siguiente canción de la lista.
    *   🔁 **Repeat (Repetición)**: Alterna entre tres estados:
        *   *Desactivado*: La música se detiene al acabar la lista.
        *   *Repetir Todo*: Vuelve a iniciar la lista de reproducción desde el principio al terminar la última canción.
        *   *Repetir Una (icono `1`)*: Repite en bucle infinito la canción actual.
6.  **Cerrar**: Desliza hacia abajo o toca la flecha de la parte superior izquierda (`v`) para minimizar el reproductor y regresar a la navegación sin interrumpir tu música.

---

### 📚 D. Biblioteca (LibraryScreen)
Tu centro de organización musical personalizable. Organizado en tres pestañas que se seleccionan deslizando lateralmente o tocando sus nombres:

#### 1. Locales
*   **¿Qué es?**: Muestra los archivos de música almacenados en la memoria interna de tu dispositivo móvil.
*   **Escaneo Inteligente**: La primera vez que abras esta pestaña, AuraMusic te pedirá permiso para acceder a tus archivos de audio. Al aceptar, la app utilizará un canal nativo (*MethodChannel*) para buscar y listar tus archivos MP3, M4A o WAV en segundos de manera eficiente sin consumir batería.
*   **Botón Refrescar**: Si descargas canciones nuevas, toca "Refrescar" para volver a escanear el almacenamiento al instante.

#### 2. Favoritos
*   **¿Qué es?**: Agrupa todas las canciones a las que les diste "Me gusta" (marcando el corazón).
*   **Persistencia Total**: Tus favoritos se guardan localmente en el dispositivo utilizando almacenamiento persistente (*SharedPreferences*), por lo que seguirán estando ahí incluso si cierras o reinicias la aplicación.

#### 3. Playlists
*   **¿Qué es?**: Administra tus propias listas de reproducción.
*   **Crear Playlist**:
    1.  Toca el botón circular morado con el signo **"+"** en la parte superior derecha de la biblioteca.
    2.  Escribe el nombre de tu nueva lista en el cuadro emergente (ej. *"Música para entrenar"*).
    3.  Presiona **Crear**. La playlist se creará instantáneamente y se guardará en tu memoria.

---

### 📝 E. Detalle de Playlists y Reordenación (PlaylistDetailScreen)
Al abrir cualquiera de tus playlists creadas, accederás a una vista detallada con herramientas avanzadas:
1.  **Botón "Reproducir Todo"**: Empieza la reproducción automática de todas las canciones de la lista desde la primera pista.
2.  **Modo Edición (Reordenación por Arrastre)**:
    *   Toca el botón de **Editar** (icono de lápiz ✏️) en la esquina superior derecha.
    *   **Eliminar Pistas**: Aparecerá un icono de papelera al lado de cada canción para quitarla de la lista de reproducción seleccionada con un solo toque.
    *   **Reordenar por Arrastre**: Mantén pulsada una canción sobre el lateral derecho y arrástrala hacia arriba o hacia abajo. Suelta la pista en la posición exacta que desees. La aplicación recordará el nuevo orden de reproducción de forma permanente.
    *   Una vez terminados los cambios, toca el botón de **Confirmar** (icono de check ✔️) para guardar la nueva estructura.

---

### 🔍 F. Buscador en Tiempo Real (SearchScreen)
Encuentra lo que deseas escuchar en segundos sin rodeos.
*   **Filtro Predictivo**: Escribe en el campo de texto. La lista comenzará a filtrarse de manera automática en tiempo real buscando coincidencias tanto en el **título de la canción** como en el **nombre del artista**.
*   **Limpiar**: Si deseas borrar tu búsqueda rápidamente, toca el botón con la "X" en el extremo derecho de la barra de búsqueda.
*   **Estado Vacío**: Si buscas un término que no coincide con ninguna canción, verás una interfaz amigable que indica que no hay resultados para tu búsqueda.

---

### 🎛️ G. Ecualizador Profesional (EqualizerScreen)
Personaliza el sonido de acuerdo a tus preferencias físicas u auriculares. Accede desde *Configuraciones -> Ecualizador*.
1.  **Visualizador de Frecuencias**: Un ecógrafo de barras dinámico en la parte superior que representa los canales de audio.
2.  **Sliders de 5 Bandas**: Modifica los tonos graves, medios y agudos en cinco frecuencias clave: `60Hz`, `120Hz`, `180Hz`, `240Hz` y `300Hz`. Desliza verticalmente hacia arriba para aumentar los decibelios (+dB) o hacia abajo para atenuarlos (-dB).
3.  **Preajustes (Presets) de Un Solo Toque**: Si prefieres configuraciones profesionales automáticas, desliza la lista inferior de preajustes y selecciona una de las siguientes opciones:
    *   `Normal`: Sonido equilibrado y plano.
    *   `Pop`: Resalta voces y frecuencias medias.
    *   `Rock`: Eleva graves y agudos para mayor potencia instrumental.
    *   `Jazz`: Enfatiza frecuencias intermedias y agudos suaves.
    *   `Bass Boost`: Potencia drásticamente los graves profundos (ideal para música urbana o electrónica).
    *   `Electronic`: Realza los sintetizadores y ritmos marcados.
    
    *Nota: Si tienes un preajuste activo y decides mover manualmente cualquier control del ecualizador, el preajuste cambiará de forma automática a "Manual".*

---

### ⚙️ H. Configuraciones y Perfil de Usuario
Controla los parámetros técnicos e identitarios de tu aplicación.
*   **Perfil de Usuario (ProfileScreen)**: Edita tu **Nombre de usuario** y **Correo electrónico**. Sube una foto o edita tus datos y presiona "Guardar Cambios" para mantener tu cuenta actualizada localmente.
*   **Borrar Caché**: Con el tiempo, la app guarda en memoria temporal las portadas de internet para que carguen más rápido. Si tu dispositivo tiene poco espacio, toca esta opción y pulsa **Confirmar** para liberar la caché de forma segura sin perder tus favoritos ni tus playlists.
*   **Audio de Alta Calidad**: Interruptor exclusivo para activar la transmisión de audio sin pérdida (*Lossless*), reservado para miembros Premium.

---

### ⭐ I. Aura Premium (PremiumScreen)
Aura Premium es una actualización opcional con un pago único y permanente de **$9.99 USD** que te brinda las siguientes ventajas exclusivas:
1.  **Sonido de Alta Calidad**: Acceso al selector de audio de ultra alta fidelidad para percibir cada instrumento con máxima claridad.
2.  **Soporte Prioritario**: Asistencia al cliente dedicada las 24 horas del día.
3.  **Características Futuras Garantizadas**: Tu pago único cubre el acceso inmediato y de por vida a las siguientes funciones que se añadirán próximamente:
    *   *Modo Offline Completo*: Descarga canciones de la nube directo a la memoria.
    *   *Notificaciones de Audio*: Alertas personalizadas en tu panel multimedia del dispositivo.
*   **Cómo Activar**: Ve al banner de configuraciones, ingresa tu correo electrónico, toca **Pagar Ahora** y el sistema validará tu cuenta Premium de por vida en segundos.

---

## 📖 5. Ejemplos de Uso Comunes

### Caso A: Cómo escanear y reproducir la música de tu teléfono
1.  Abre AuraMusic y ve al menú de **Librería** (tercer icono de la barra inferior).
2.  Selecciona la pestaña **Locales**.
3.  Si la app te solicita permisos para leer tus archivos multimedia, presiona **Permitir**.
4.  Si ya tenías canciones guardadas en tu carpeta "Music" o "Descargas" del teléfono, aparecerán en forma de lista.
5.  Toca cualquiera de ellas para comenzar a escuchar en alta definición.

### Caso B: Cómo armar tu lista de reproducción favorita para el fin de semana
1.  Ve a **Librería** -> pestaña **Playlists**.
2.  Toca el botón **"+"** arriba a la derecha, escribe *"Fin de Semana"* y presiona **Crear**.
3.  Dirígete a la pantalla de **Inicio** o utiliza el **Buscador** para encontrar las canciones que quieres agregar.
4.  Toca los tres puntos `...` (o utiliza el sistema de favoritos) para ubicar tus canciones.
5.  Para cambiar el orden de las canciones que agregaste, abre tu playlist *"Fin de Semana"*, toca el icono de lápiz (✏️) en la parte superior derecha, presiona la canción elegida y arrástrala hacia arriba o abajo a la posición que desees. Toca el check (✔️) para confirmar.

### Caso C: Cómo ecualizar música para unos auriculares con bajos pobres
1.  Inicia la reproducción de tu lista de canciones favorita en AuraMusic.
2.  Toca el engranaje (⚙️) en la parte superior derecha de la pantalla de inicio para abrir **Configuraciones**.
3.  Selecciona la opción **Ecualizador**.
4.  En la lista horizontal de preajustes ubicada en la parte inferior, toca la opción **Bass Boost**.
5.  Notarás de inmediato cómo el sonido adquiere mayor cuerpo y potencia en las frecuencias bajas (`60Hz` y `120Hz`).

---

## 🛠️ 6. Solución de Problemas Comunes (FAQ)

### ❓ 1. Acepté los permisos pero no aparece ninguna canción en la pestaña "Locales"
*   **Causa**: Las canciones pueden estar en una carpeta que el sistema de almacenamiento de Android no escanea por defecto, o el formato del archivo de música no está soportado.
*   **Solución**:
    1. Asegúrate de que tus canciones estén en formatos de audio estándar (como `.mp3`, `.m4a` o `.wav`).
    2. Coloca tus archivos de música dentro de las carpetas predeterminadas de tu dispositivo móvil, tales como **"Music"** (Música) o **"Download"** (Descargas).
    3. Abre la pestaña **Locales** en tu Biblioteca y pulsa el botón **Refrescar** para forzar un nuevo escaneo del almacenamiento.

### ❓ 2. Las canciones de internet se detienen o tardan mucho en cargar
*   **Causa**: La transmisión de canciones en streaming de AuraMusic requiere una conexión a Internet estable y con suficiente ancho de banda.
*   **Solución**: 
    1. Verifica que tu Wi-Fi o red de Datos Móviles esté activa y navegando correctamente.
    2. Si estás utilizando datos móviles, asegúrate de que no tienes activa una restricción de consumo de datos en segundo plano para AuraMusic en los ajustes de tu sistema operativo.

### ❓ 3. ¿El botón "Borrar Caché" eliminará mis canciones descargadas o mis playlists?
*   **Causa**: Temor a perder la personalización o archivos.
*   **Solución**: **No.** El botón *Borrar Caché* es completamente seguro. Solo elimina los archivos de imagen temporales descargados de internet (las portadas de álbumes cargadas en la pantalla) para liberar espacio físico de almacenamiento. Tus playlists creadas, tus canciones marcadas con favoritos y tus datos de usuario permanecen completamente intactos y seguros.

### ❓ 4. No puedo activar la opción de "Audio de alta calidad" en Configuraciones
*   **Causa**: Esta función es exclusiva para usuarios con membresía Premium activa.
*   **Solución**: Abre **Configuraciones**, presiona el banner **Obtener Aura Premium** en la parte superior, introduce tu correo y realiza el pago único de $9.99 USD. Una vez activo, el interruptor se desbloqueará y podrás disfrutar del sonido sin pérdida.

---

¡Gracias por elegir **AuraMusic** para acompañar tu día a día con el mejor sonido! Si tienes alguna duda adicional o requieres asistencia técnica prioritaria, no dudes en activar tu membresía Premium para contactar a nuestro equipo de soporte prioritario 24/7. 🎶
