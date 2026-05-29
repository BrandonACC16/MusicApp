# 🗺️ Comportamiento y Flujo de Interacción Simplificado - AuraMusic

Este documento resume de forma sencilla cómo navega el usuario por la app, sus opciones principales y presenta un diagrama de flujo directo y fácil de comprender.

---

## 🧭 1. Menús y Navegación del Usuario

El usuario se mueve en la aplicación a través de **3 pantallas principales** seleccionables desde el menú inferior, además de un **reproductor flotante** y los **ajustes**:

1.  **Inicio (HomeScreen)**: Muestra carruseles de canciones recomendadas ("Top Songs", "Jump Back In") y la lista completa del catálogo.
    *   **Acción**: Tocar el icono de engranaje (⚙️) abre la pantalla de **Configuraciones**.
2.  **Buscar (SearchScreen)**: Barra para buscar canciones o artistas con filtro instantáneo en tiempo real.
3.  **Librería (LibraryScreen)**: Organizada en 3 pestañas superiores deslizables:
    *   *Locales*: Canciones del almacenamiento del teléfono.
    *   *Favoritos*: Pistas que el usuario marcó con el corazón.
    *   *Playlists*: Listas creadas por el usuario (permite crear con el botón `+`, reordenar canciones arrastrándolas o eliminarlas).

### 🎵 El Flujo de Audio (Mini-Player & Reproductor Completo)
*   Al tocar **cualquier canción** en la app, esta empieza a sonar y aparece el **Mini-Player** en la parte inferior.
*   Al tocar el Mini-Player, este se expande y abre el **Reproductor Completo** con los controles principales (Play/Pausa, Anterior/Siguiente, Aleatorio, Repetición y Favorito).

---

## 🛠️ 2. Pantalla de Configuraciones
Permite al usuario gestionar parámetros adicionales:
*   **Mi Perfil**: Cambiar nombre y correo.
*   **Ecualizador**: Elegir ajustes de sonido (*Pop, Rock, Bass Boost*, etc.) o calibrarlo manualmente.
*   **Aura Premium**: Comprar la versión completa para sonido HD.
*   **Borrar Caché**: Liberar espacio eliminando imágenes temporales sin perder playlists ni favoritos.

---

## 📊 3. Diagrama de Flujo del Funcionamiento (Sencillo)

Este diagrama representa de forma compacta y clara el camino de navegación y las decisiones en **AuraMusic**:

```mermaid
graph TD
    %% Nodo de Inicio
    A[Inicio de la App] --> B[Menú Inferior - 3 Opciones]

    %% Las 3 Pantallas Principales
    B --> C[1. Inicio - HomeScreen]
    B --> D[2. Buscar - SearchScreen]
    B --> E[3. Librería - LibraryScreen]

    %% Flujo Inicio e Hijos
    C --> |Icono ⚙️| F[Configuraciones]
    F --> F1[Perfil]
    F --> F2[Ecualizador]
    F --> F3[Aura Premium]
    
    %% Flujo Buscar
    D --> |Escribir texto| G[Lista de Resultados]

    %% Flujo Librería e Hijos
    E --> H1[Locales]
    E --> H2[Favoritos]
    E --> H3[Playlists]
    H3 --> |Tocar Playlist| H3a[Detalle de Playlist]

    %% Flujo de Audio Común
    C & G & H1 & H2 & H3a --> |Tocar cualquier canción| I[Mini-Player Flotante]
    I --> |Tocar para expandir| J[Reproductor Completo]
    
    %% Controles Multimedia
    J --> |Acciones principales| K[Play / Pausa, Anterior / Siguiente, Shuffle, Bucle, Favorito]
```
