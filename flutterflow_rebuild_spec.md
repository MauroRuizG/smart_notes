# Especificación de Reconstrucción para FlutterFlow: SmartNotes (MenteVault)

Este documento contiene la especificación detallada del diseño, estructura y lógica de la aplicación **SmartNotes** (también denominada en interfaz como **MenteVault • Escuela**) para su reconstrucción paso a paso dentro de la plataforma **FlutterFlow** utilizando **Supabase** como backend.

---

## 1. Resumen General de la App

*   **Nombre de la app:** SmartNotes (MenteVault)
*   **Propósito:** Aplicación móvil y web orientada a estudiantes para crear, gestionar y organizar apuntes académicos (notas) clasificados por materias académicas. Permite realizar búsquedas rápidas, marcar notas como favoritas, fijar notas importantes en la parte superior y archivar apuntes.
*   **Flujo Principal del Usuario:**
    1.  El usuario abre la app y llega a la pantalla de **Login/Registro**.
    2.  Al autenticarse, es redirigido al **Tablero Principal (Welcome)**.
    3.  En el tablero, puede ver sus notas organizadas en una cuadrícula (grid), filtrar por estado (Todas, Fijadas, Favoritas, Archivadas) o por materia (General, Matemáticas, Física, etc.), y realizar búsquedas por texto.
    4.  Puede tocar el botón flotante **"+"** para ir al **Editor de Notas** y crear una nueva nota.
    5.  Puede tocar cualquier nota existente para verla, editarla o eliminarla.

---

## 2. Lista Completa de Pantallas / Rutas

| Nombre Técnico (Código) | Nombre Sugerido (FlutterFlow) | Ruta URL | Propósito |
| :--- | :--- | :--- | :--- |
| `login_inicial_widget.dart` | `LoginInicial` | `/loginInicial` | Acceso a la aplicación y registro de nuevos usuarios mediante Email y Contraseña. |
| `welcome_widget.dart` | `Welcome` | `/welcome` | Tablero principal (Dashboard) donde se listan las notas del usuario con filtros y búsqueda. |
| `note_editor_widget.dart` | `NoteEditor` | `/noteEditor` | Creación y edición de notas individuales, permitiendo además alternar sus estados (favorito, fijado, archivado). |

---

## 3. Especificación Detallada de Pantallas

### A. Pantalla: `LoginInicial`

*   **Propósito:** Permitir a los usuarios iniciar sesión o registrarse.
*   **Estructura Visual Jerárquica y Componentes:**
    *   **Scaffold** (Fondo: Blanco `#FFFFFF`)
        *   **SafeArea**
            *   **Stack**
                *   **Padding** (32px lateral, 12px superior, 32px inferior)
                    *   **Container** (Header de la app):
                        *   Ancho: `double.infinity`, Alto: `230px`, Borde: `16px` de radio.
                        *   Fondo: Gris claro `#F1F4F8`.
                        *   Alineación: Centrado.
                        *   Hijo: **Text** "SmartNotes" (Tamaño: `36px`, Fuente: `Plus Jakarta Sans`, Peso: `Bold/w600`, Color: `#101213`).
                *   **Align** (Alineación superior-centrada `(0.0, -1.0)`) con Padding superior de `170px`.
                    *   **SingleChildScrollView**
                        *   **Column** (Centrada)
                            *   **Container** (Caja del formulario):
                                *   Ancho: `double.infinity`, Máx. Ancho: `570px`.
                                *   Alto: `630px` (móvil) o `530px` (pantallas >= 768px).
                                *   Fondo: Blanco `#FFFFFF`, Bordes: `12px` de radio, Borde exterior: `#F1F4F8` de 2px de ancho.
                                *   Sombra: `blurRadius: 4.0, color: #33000000, offset: (0, 2)`.
                                *   Hijo: **Column**
                                    *   **TabBar** (Controlador de pestañas):
                                        *   Pestañas: **"Registrate"** y **"Inicia Sesion"**.
                                        *   Color de etiqueta activa: `#101213`, Inactiva: `#57636C`.
                                        *   Color de indicador: `#4B39EF`, Grosor: `3px`.
                                        *   Fuente: `Plus Jakarta Sans`, Tamaño: `18px`, Peso: `Medium/w500`.
                                    *   **TabBarView** (Contenido de pestañas):
                                        *   **Pestaña 1: Registro (Registrate)**
                                            *   **Text:** "Create Account" (`24px`, `Plus Jakarta Sans`, `Medium/w500`, Color: `#101213`).
                                            *   **Text:** "Let's get started by filling out the form below." (`14px`, `Plus Jakarta Sans`, Color: `#57636C`, Padding inferior: 24px).
                                            *   **TextField (Email):** Etiqueta: "Email", Fondo: Blanco, Borde redondeado: `40px`, Relleno (Padding): `24px`.
                                            *   **TextField (Password):** Etiqueta: "Password", Ocultar texto, Ícono de ojo al final para alternar visibilidad, Borde redondeado: `40px`.
                                            *   **Button (Get Started):** Texto: "Get Started", Fondo: `#4B39EF`, Texto: Blanco, Alto: `52px`, Ancho: `230px`, Borde redondeado: `40px`, Elevación: `3`.
                                        *   **Pestaña 2: Login (Inicia Sesion)**
                                            *   **Text:** "Bienvenido" (`24px`, `Plus Jakarta Sans`, Color: `#101213`).
                                            *   **Text:** "Llena la informacion mas abajo para registrarte." [sic] (`14px`, `Plus Jakarta Sans`, Color: `#57636C`, Padding inferior: 24px).
                                            *   **TextField (Email/Correo):** Etiqueta: "Correo", Fondo: Blanco, Borde redondeado: `40px`.
                                            *   **TextField (Password/Contraseña):** Etiqueta: "Contraseña", Ocultar texto, Ícono de ojo, Borde redondeado: `40px`.
                                            *   **Button (Continuar):** Texto: "Continuar", Fondo: `#4B39EF`, Texto: Blanco, Alto: `52px`, Ancho: `230px`, Borde redondeado: `40px`.
*   **Acciones y Lógica:**
    *   **Botón "Get Started" (Registro):**
        1.  Acción de autenticación: `Supabase Auth - Create Account`.
        2.  Acción de base de datos: `Supabase - Insert Row` en la tabla `profiles` (`id: currentUserUid`, `display_name: currentUserEmail`).
        3.  Acción de navegación: Redirige a la página `Welcome`.
    *   **Botón "Continuar" (Login):**
        1.  Acción de autenticación: `Supabase Auth - Log In` con Email y Contraseña.
        2.  Acción de navegación: Redirige a la página `Welcome`.

---

### B. Pantalla: `Welcome` (Tablero / Dashboard)

*   **Propósito:** Pantalla principal de la app que lista, filtra y permite buscar notas.
*   **Estructura Visual Jerárquica y Componentes:**
    *   **Scaffold** (Fondo: Tema `primaryBackground` / `#F1F4F8`)
        *   **SafeArea**
            *   **Column**
                *   **Header Section** (Padding: `20px` izq/der, `16px` sup, `8px` inf):
                    *   **Row** (Space Between)
                        *   **Column** (Saludo)
                            *   **Text (Nombre de usuario):** "¡Hola, [Nombre]! 👋" (`24px`, `Outfit`, `Bold`, Color: `primaryText`).
                            *   **Text (Subtítulo):** "MenteVault • Escuela" (`14px`, `Outfit`, Color: `secondaryText`).
                        *   **Row** (Botones de acción rápida)
                            *   **IconButton (Modo Oscuro):** Ícono `light_mode_rounded` o `dark_mode_rounded`. Cambia el modo de tema de la aplicación.
                            *   **IconButton (Cerrar Sesión):** Ícono `logout_rounded` (Color: `#FF5963` / `error`).
                *   **Search Bar Section** (Padding: `20px` horizontal, `8px` vertical):
                    *   **Container** (Fondo: `secondaryBackground` / `#FFFFFF`, Borde redondeado: `16px`, Borde exterior: `alternate` / `#E0E3E7` de 1px):
                        *   **Row**
                            *   Ícono `search_rounded` (Gris).
                            *   **TextField:** "Buscar notas por título o contenido...", Fuente: `Outfit`, quita bordes decorativos.
                            *   Ícono `clear_rounded` (aparece solo si el texto de búsqueda no está vacío).
                *   **Status Filter Section** (Horizontal Scroll, Padding: `20px` horizontal, `12px` vertical):
                    *   Botones tipo Chips horizontales para filtrar por estado: `Todas`, `Fijadas`, `Favoritas`, `Archivadas`.
                    *   Estilo activo: Fondo `#4B39EF` (`primary`), Texto Blanco.
                    *   Estilo inactivo: Fondo Blanco, Borde gris, Texto `#14181B`.
                *   **Category Filter Section** (Horizontal Scroll, Padding: `20px` horizontal, `4px` vertical):
                    *   Chips de selección (ChoiceChips) para filtrar por materias:
                        *   `Todas` (Ícono: `grid_view_rounded`, Color: `Indigo`)
                        *   `General` (Ícono: `description_outlined`, Color: `BlueGrey`)
                        *   `Matemáticas` (Ícono: `calculate_outlined`, Color: `Blue`)
                        *   `Física / Química` (Ícono: `science_outlined`, Color: `Green`)
                        *   `Historia` (Ícono: `history_edu_outlined`, Color: `Orange`)
                        *   `Programación` (Ícono: `code_outlined`, Color: `Purple`)
                        *   `Arte / Literatura` (Ícono: `palette_outlined`, Color: `Pink`)
                *   **Main Notes Area** (Expandido, con **RefreshIndicator** tirando para actualizar):
                    *   **CustomScrollView**
                        *   *Sub-sección 1: Notas Fijadas* (Sólo se muestra si hay notas marcadas como `is_pinned` y la categoría y el estado seleccionados son "Todas").
                            *   Título: "Fijadas" (con ícono `push_pin_rounded` en color `Amber`).
                            *   **Horizontal ListView** con tarjetas de notas fijadas.
                        *   *Sub-sección 2: Notas Normales* (Título: "Otras Notas" si hay fijadas, "Notas" si no las hay).
                            *   **SliverGrid** (2 columnas, espacio de `12px`, ratio de aspecto `0.85`).
                            *   Muestra las tarjetas de notas filtradas.
                        *   *Estado Vacío (Empty State):* Si no hay notas cargadas, muestra una animación Lottie o un ícono `description_outlined` con el texto "No se encontraron notas" y un subtítulo instructivo.
    *   **FloatingActionButton (FAB):**
        *   Botón circular con gradiente lineal (`primary` a `secondary` -> `#4B39EF` a `#39D2C0`), ícono `add_rounded` (Blanco, `30px`).
*   **Acciones y Lógica:**
    *   **FAB:** Navega a la página `NoteEditor` (espera retorno de parámetro). Al regresar con valor `true`, refresca la consulta.
    *   **IconButton (Logout):** Ejecuta `Supabase Auth - Log Out` y redirige a la pantalla `LoginInicial`.
    *   **IconButton (Theme Toggle):** Invoca la acción de cambiar tema (Claro / Oscuro) del sistema.
    *   **Tarjeta de Nota (Tap):** Navega a `NoteEditor` pasando el registro completo de la nota (`noteRow`) como parámetro.
    *   **Tarjeta de Nota (Controles rápidos):**
        *   Tocar Favorito (Ícono corazón): Actualiza el campo `is_favorite` en Supabase y refresca la lista.
        *   Tocar Pin (Ícono pin): Actualiza el campo `is_pinned` en Supabase y refresca la lista.
        *   Tocar Archivar (Ícono caja/archivo): Actualiza el campo `is_archived` en Supabase, refresca la lista y muestra un SnackBar de confirmación con acción para deshacer.
        *   Tocar Eliminar (Ícono basura - solo en notas normales): Abre un diálogo de alerta de confirmación. Si el usuario confirma, elimina la nota de la base de datos y refresca.

---

### C. Pantalla: `NoteEditor`

*   **Propósito:** Crear una nueva nota o editar una nota existente.
*   **Estructura Visual Jerárquica y Componentes:**
    *   **Scaffold** (Fondo: Tema `primaryBackground`)
        *   **AppBar**
            *   Botón atrás: Ícono `arrow_back_ios_new_rounded`. Navega a la pantalla anterior sin guardar.
            *   Título: "Nueva Nota" (si `noteRow` es nulo) o "Editar Nota" (si `noteRow` tiene datos). Estilo: `Outfit`, `SemiBold/w600`, `20px`.
            *   Acción (Derecha): Botón de tipo texto **"Guardar"** (Color: `#4B39EF`, `Bold`, `16px`). Si está cargando, muestra un indicador de progreso circular (`CircularProgressIndicator`).
        *   **SafeArea**
            *   **Column**
                *   **Category Selector Bar** (Fondo: `secondaryBackground` / `#FFFFFF`):
                    *   **Padding** con el texto "MATERIA / CATEGORÍA" (`Outfit`, `w700`, tamaño pequeño, espacio de letras `1.0`).
                    *   **Horizontal ScrollView** conteniendo **FilterChips** para las materias (`General`, `Matemáticas`, `Física / Química`, `Historia`, `Programación`, `Arte / Literatura`).
                    *   Estilo de Chip Seleccionado: Color correspondiente de la materia, texto Blanco.
                *   **Editor Container** (Expandido, Padding: `20px` alrededor):
                    *   **Container** (Fondo: `secondaryBackground`, Borde redondeado: `16px`, Borde exterior: `alternate` de 1px):
                        *   **Column**
                            *   **TextFormField (Título):** Hint: "Título de la Nota...", Estilo: `Outfit`, `w600/Bold`, `22px`. Quitar bordes.
                            *   **Divider** (Grosor: 1px).
                            *   **TextFormField (Contenido):** Hint: "Comienza a escribir tus apuntes aquí...", Multilínea, expandible, Estilo: `Outfit`, `16px`. Quitar bordes.
                *   **Quick Actions Bottom Bar** (Fondo: `secondaryBackground`, Borde superior de 1px):
                    *   **Row** con distribución equitativa (`Space Around`):
                        *   **Acción Rápida 1 (Favorito):** Ícono `favorite` (Rojo si está activo, Gris si está inactivo) + Texto "Favorito".
                        *   **Acción Rápida 2 (Fijar):** Ícono `push_pin` (Amarillo si está activo, Gris si está inactivo) + Texto "Fijar".
                        *   **Acción Rápida 3 (Archivar):** Ícono `archive` (Verde azulado/Teal si está activo, Gris si está inactivo) + Texto "Archivar".
*   **Acciones y Lógica:**
    *   **Carga inicial (`initState`):** Si se le pasa una nota como parámetro (`noteRow`), se precargan los campos correspondientes (`title`, `content`, `category`, `is_favorite`, `is_pinned`, `is_archived`).
    *   **Acción Guardar:**
        1.  Validar que el campo Título no esté vacío (si lo está, muestra un SnackBar de advertencia).
        2.  Activar estado de carga (`isLoading = true`).
        3.  Si la nota es **nueva** (`noteRow` es nulo):
            *   Ejecuta `Supabase - Insert Row` en la tabla `notes` con los campos del formulario y `user_id = currentUserUid`.
        4.  Si la nota es **existente**:
            *   Ejecuta `Supabase - Update Row` filtrando por el ID de la nota actual. Se actualizan los campos de texto, estados booleanos y el campo `updated_at = currentTime`.
        5.  Desactivar estado de carga.
        6.  Mostrar SnackBar de éxito.
        7.  Cerrar la pantalla actual pasando el parámetro `true` de retorno.

---

## 4. Estructura de la Base de Datos en Supabase

### Tabla 1: `profiles`
*   **Propósito:** Almacena metadatos del perfil de usuario sincronizados tras el registro.
*   **Campos y Estructura:**

| Nombre de Columna | Tipo de Datos | Obligatorio | Descripción / Relación |
| :--- | :--- | :---: | :--- |
| `id` | `uuid` (String) | **Sí** | Clave primaria. Llave foránea a la tabla de autenticación de usuarios (`auth.users.id`). |
| `display_name` | `text` (String) | No | Nombre legible para mostrar. Por defecto se inicializa con el correo del usuario en el registro. |
| `email` | `text` (String) | No | Correo electrónico del usuario. |
| `created_at` | `timestamp` (DateTime) | No | Fecha de creación del perfil. |

---

### Tabla 2: `notes`
*   **Propósito:** Almacena los apuntes y notas creadas por los estudiantes.
*   **Campos y Estructura:**

| Nombre de Columna | Tipo de Datos | Obligatorio | Descripción / Relación |
| :--- | :--- | :---: | :--- |
| `id` | `uuid` (String) | **Sí** | Clave primaria. Identificador único autogenerado de la nota. |
| `user_id` | `uuid` (String) | **Sí** | Llave foránea que asocia la nota con un usuario (`auth.users.id`). Utilizado para filtrar la pertenencia. |
| `title` | `text` (String) | **Sí** | Título de la nota. Obligatorio para guardar. |
| `content` | `text` (String) | No | Texto con el contenido detallado de los apuntes. |
| `category` | `text` (String) | No | Materia o etiqueta de clasificación (General, Matemáticas, etc.). Por defecto: `'General'`. |
| `tags` | `text` (String) | No | Etiquetas separadas o palabras clave (opcional). |
| `priority` | `text` (String) | No | Nivel de importancia (opcional). |
| `is_favorite` | `bool` (Boolean) | No | Indica si el usuario la marcó como favorita. Por defecto: `false`. |
| `is_pinned` | `bool` (Boolean) | No | Indica si la nota está fija en la sección superior. Por defecto: `false`. |
| `is_archived` | `bool` (Boolean) | No | Indica si la nota está archivada (se oculta de la vista principal). Por defecto: `false`. |
| `reminder_at` | `timestamp` (DateTime) | No | Fecha/Hora de recordatorio configurada por el usuario (opcional). |
| `created_at` | `timestamp` (DateTime) | No | Fecha/Hora de creación. |
| `updated_at` | `timestamp` (DateTime) | No | Fecha/Hora de la última actualización. |

---

### Tabla 3: `tasks` *(Definida en base de datos pero inactiva en UI)*
*   **Propósito:** Almacena tareas o recordatorios de tipo lista de pendientes (To-Do).
*   **Campos y Estructura:**
    *   `id` (`uuid`, PK, obligatorio)
    *   `title` (`text`, obligatorio)
    *   `description` (`text`, opcional)
    *   `is_done` (`bool`, opcional)
    *   `created_at` (`timestamp`, opcional)

---

## 5. Diseño y Estética Global (Theme System)

FlutterFlow permite configurar el sistema de diseño global de la aplicación. Estos son los valores clave a introducir:

### Paleta de Colores Básica
*   **Primary (Color Principal):** `#4B39EF` (Violeta vibrante para botones principales y branding).
*   **Secondary (Secundario):** `#39D2C0` (Celeste/Teal para acentos e indicadores activos).
*   **Tertiary (Terciario):** `#EE8B60` (Naranja/Coral).
*   **Primary Background (Fondo):** `#F1F4F8` (Gris azulado muy claro para vistas generales).
*   **Secondary Background:** `#FFFFFF` (Blanco para tarjetas y contenedores de formularios).
*   **Primary Text (Texto):** `#14181B` (Gris oscuro/negro para títulos legibles).
*   **Secondary Text:** `#57636C` (Gris medio para subtítulos y textos descriptivos).
*   **Alternate (Bordes y separadores):** `#E0E3E7`.
*   **Error / Danger:** `#FF5963` (Rojo suave para eliminar o cerrar sesión).
*   **Success:** `#249689` (Verde).

### Tipografías
*   **Títulos principales y logos:** `Plus Jakarta Sans` (ej. Logo SmartNotes en Login).
*   **Encabezados y textos del tablero:** `Outfit` (ej. Saludo del usuario, títulos de notas).
*   **Textos de cuerpo, campos y etiquetas:** `Inter` (ej. Cuerpo de las notas, formularios).

### Estilo de Tarjetas de Notas
*   **Esquinas:** Redondeadas a `16px` para notas normales y `20px` para notas fijadas.
*   **Sombra:** Suave (`blurRadius: 3.0, offset: (0, 2), color: black 2%`).
*   **Detalle Superior:** Las tarjetas normales tienen una barra de color superior de `4px` de alto que cambia según la materia de la nota:
    *   `General` -> `#607D8B` (BlueGrey)
    *   `Matemáticas` -> `#2196F3` (Blue)
    *   `Física / Química` -> `#4CAF50` (Green)
    *   `Historia` -> `#FF9800` (Orange)
    *   `Programación` -> `#9C27B0` (Purple)
    *   `Arte / Literatura` -> `#E91E63` (Pink)
    *   *Notas Fijadas:* Su tarjeta completa tiene un gradiente lineal usando el color de la materia (`con opacidades de 85% a 60%`).

---

## 6. Guía de Reconstrucción Paso a Paso en FlutterFlow

### Fase 1: Configuración Inicial del Proyecto
1.  Crear un nuevo proyecto vacío en FlutterFlow llamado **SmartNotes** (o **MenteVault**).
2.  En la pestaña **Theme Settings**, configurar la paleta de colores y las fuentes (`Plus Jakarta Sans`, `Outfit` e `Inter`) como se especifica en la sección de Diseño Global. Activar el soporte para Modo Oscuro con los colores correspondientes.

### Fase 2: Conexión con Supabase
1.  Ir a **Settings -> Integrations -> Supabase** y habilitar la integración.
2.  Introducir el **Project URL** (`https://abtvgtgtdnkktnljdyoj.supabase.co`) y el **Anon Key** de tu proyecto.
3.  Hacer clic en **Get Schema** para sincronizar las tablas de base de datos.
4.  Activar **Supabase Authentication** en la configuración de la app, estableciendo la tabla `profiles` como la colección de perfil de usuario si es necesario, y seleccionando la página de inicio (`Welcome`) y la página de Login (`LoginInicial`).

### Fase 3: Crear los Estados Locales y de Página
*   **En la Página `Welcome` (Tablero):**
    *   Crear una variable de estado de página (Page State) llamada `selectedStatus` (Tipo: String, Valor por defecto: `'Todas'`).
    *   Crear una variable de estado de página llamada `selectedCategory` (Tipo: String, Valor por defecto: `'Todas'`).
*   **En la Página `NoteEditor` (Editor):**
    *   Crear un parámetro de página (Page Parameter) llamado `noteRow` (Tipo: Supabase Row de la tabla `notes`, Opcional/Nullable).
    *   Crear variables de estado de página:
        *   `selectedCategory` (String, por defecto `'General'`)
        *   `isFavorite` (Boolean, por defecto `false`)
        *   `isPinned` (Boolean, por defecto `false`)
        *   `isArchived` (Boolean, por defecto `false`)

---

### Fase 4: Reconstruir Página `LoginInicial`
1.  Crear una nueva página en blanco llamada `LoginInicial`.
2.  Recrear la interfaz usando un componente **TabBar** con dos pestañas: "Registrate" e "Inicia Sesion".
3.  En la pestaña de **Registro**:
    *   Arrastrar campos para Email y Password.
    *   Configurar el botón "Get Started" con las siguientes acciones:
        *   **Action 1:** `Supabase Authentication -> Create Account` (pasar campos de texto correspondientes).
        *   **Action 2:** `Supabase -> Insert Row` en la tabla `profiles`. Pasar campos: `id = User ID (Auth)`, `display_name = Email (Auth)`.
        *   **Action 3:** `Navigate To -> Welcome`.
4.  En la pestaña de **Inicio de Sesión**:
    *   Campos para Email y Password.
    *   Botón "Continuar" con las siguientes acciones:
        *   **Action 1:** `Supabase Authentication -> Log In`.
        *   **Action 2:** `Navigate To -> Welcome`.

---

### Fase 5: Reconstruir Página `Welcome` (Tablero)
1.  Crear una nueva página en blanco llamada `Welcome`.
2.  Añadir el encabezado con el texto dinámico que salude al usuario: `¡Hola, [Authenticated User - Display Name]! 👋` (si display name es vacío, usar el email recortado antes del `@`).
3.  Implementar el buscador con un **TextField** y añadir un botón de "limpiar búsqueda" condicional.
4.  Crear la barra de filtros horizontales de Estado (`Todas`, `Fijadas`, `Favoritas`, `Archivadas`) usando un Row con desplazamiento y contenedores interactivos. Al presionar uno, actualizar el estado de página `selectedStatus`.
5.  Crear la barra de filtros horizontales de Categoría/Materia utilizando un Row de desplazamientos con **ChoiceChips**. Al seleccionar uno, actualizar el estado de página `selectedCategory`.
6.  **Backend Query (Carga de Notas):**
    *   En el contenedor principal o listado, definir una consulta de Supabase (`Backend Query -> Query Supabase Rows`).
    *   Tabla: `notes`.
    *   Filtro obligatorio: `user_id == Current Authenticated User UID`.
    *   Ordenamiento: `created_at` en sentido descendente (`Descending`).
7.  **Lógica de Filtrado Local (en FlutterFlow):**
    *   Dado que FlutterFlow permite filtrar los resultados de la consulta localmente en listas/grids, aplicar filtros sobre la consulta de Supabase usando las variables de estado:
        *   Si `selectedStatus == 'Archivadas'`: Mostrar notas con `is_archived == true`.
        *   Si `selectedStatus == 'Todas'`: Mostrar notas con `is_archived != true` o nulo.
        *   Si `selectedStatus == 'Fijadas'`: Filtrar `is_pinned == true`.
        *   Si `selectedStatus == 'Favoritas'`: Filtrar `is_favorite == true`.
        *   Si `selectedCategory != 'Todas'`: Filtrar `category == selectedCategory`.
        *   Búsqueda: Si el texto de búsqueda no está vacío, filtrar notas cuyo `title` o `content` contenga el texto del TextField.
8.  **Recrear las Tarjetas:**
    *   *Sección Horizontal de Fijadas:* Generar hijos dinámicos a partir de la lista filtrada de notas donde `is_pinned == true`.
    *   *Sección Grid:* Usar un GridView de 2 columnas para el resto de las notas.
    *   Configurar los íconos de interacción rápida (Favorito, Pin, Archivar, Eliminar) dentro de cada tarjeta para actualizar la fila de Supabase usando el ID de la nota y actualizar la vista.

---

### Fase 6: Reconstruir Página `NoteEditor`
1.  Crear una nueva página en blanco llamada `NoteEditor`. Configurar el parámetro de entrada `noteRow`.
2.  En la acción **On Page Load** de la página:
    *   Añadir una acción condicional: Si `noteRowIsSet == True`, usar acciones para actualizar los estados locales de la página:
        *   Establecer `selectedCategory = noteRow.category`
        *   Establecer `isFavorite = noteRow.is_favorite`
        *   Establecer `isPinned = noteRow.is_pinned`
        *   Establecer `isArchived = noteRow.is_archived`
3.  Vincular los controladores de texto del Título y el Contenido de la nota con `noteRow.title` y `noteRow.content` (valores iniciales).
4.  Crear la barra horizontal de materias usando **FilterChips**. Configurar la selección para actualizar la variable local de página `selectedCategory`.
5.  **Botón Guardar (Acción):**
    *   Insertar un bloque de acción condicional para decidir si crear o actualizar:
        *   **Condición (Si `noteRow` NO está definido):**
            *   Ejecutar `Supabase -> Insert Row` en la tabla `notes` enviando: `user_id = currentUserUid`, `title`, `content`, `category = selectedCategory`, `is_favorite = isFavorite`, `is_pinned = isPinned`, `is_archived = isArchived`.
        *   **Condición (Si `noteRow` SÍ está definido):**
            *   Ejecutar `Supabase -> Update Row` en la tabla `notes` buscando la nota con `id == noteRow.id`. Enviar campos modificados y agregar `updated_at = Current Time`.
    *   Mostrar mensaje de éxito en pantalla (SnackBar).
    *   Ejecutar la acción `Navigate Back` pasando un parámetro de retorno `true`.
6.  **Barra Inferior de Acciones Rápidas:**
    *   Configurar cada botón de alternancia (`Favorito`, `Fijar`, `Archivar`) para que actualice su respectivo estado local booleano en la página (`isFavorite`, `isPinned`, `isArchived`), modificando visualmente el color del ícono al instante.

---

## 7. Checklist FlutterFlow para Clase

Esta lista se puede usar para marcar el progreso real en el lienzo de FlutterFlow:

- [ ] **Paso 1:** Configurar colores de la marca (`#4B39EF`, `#39D2C0`, `#EE8B60`, fondo `#F1F4F8`).
- [ ] **Paso 2:** Importar las fuentes de Google Fonts: `Plus Jakarta Sans`, `Outfit` y `Inter`.
- [ ] **Paso 3:** Conectar la integración de Supabase ingresando el URL y el Anon Key.
- [ ] **Paso 4:** Obtener el esquema de Supabase y validar que las tablas `notes` y `profiles` aparezcan correctamente.
- [ ] **Paso 5:** Habilitar Supabase Auth y configurar las rutas de redirección para usuario logueado e invitado.
- [ ] **Paso 6:** Construir la pantalla `LoginInicial` con la interfaz de dos pestañas (TabBar).
- [ ] **Paso 7:** Configurar la acción de registro para insertar el perfil correspondiente en la tabla `profiles`.
- [ ] **Paso 8:** Construir la pantalla `Welcome` añadiendo el diseño del tablero, chips de materia e inputs de búsqueda.
- [ ] **Paso 9:** Configurar el query de Supabase en la página `Welcome` para consultar las notas del usuario autenticado.
- [ ] **Paso 10:** Implementar la lógica de filtros locales basados en los Page States de estado y materia.
- [ ] **Paso 11:** Construir la pantalla `NoteEditor` con campos de título, contenido, chips de materia y botones inferiores.
- [ ] **Paso 12:** Configurar el parámetro de entrada `noteRow` en `NoteEditor` y la precarga de datos al iniciar la página.
- [ ] **Paso 13:** Configurar las acciones del botón **Guardar** para realizar `Insert Row` o `Update Row` en Supabase de manera condicional.
- [ ] **Paso 14:** Añadir confirmaciones visuales de éxito/error (SnackBars) y flujos de retorno de página.
- [ ] **Paso 15:** Probar la app en el simulador de FlutterFlow para verificar que las notas se sincronicen perfectamente en tiempo real con Supabase.
