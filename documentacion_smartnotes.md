# Documentación del Proyecto: SmartNotes / MenteVault

---

## Portada

*   **Nombre del Proyecto:** SmartNotes / MenteVault
*   **Materia:** Desarrollo de Aplicaciones Móviles
*   **Alumno:** [Nombre del alumno]
*   **Profesor:** [Nombre del profesor]
*   **Fecha de Entrega:** [Fecha de entrega]

---

## 1. Introducción

**SmartNotes / MenteVault** es una aplicación móvil diseñada para ayudar a los estudiantes a gestionar y organizar sus apuntes escolares cotidianos. Actúa como un cofre digital ("Vault") donde el usuario puede almacenar, clasificar y recuperar información académica de manera ágil. El propósito principal es simplificar el registro de notas en clases y proveer un entorno estructurado que evite la pérdida de apuntes físicos.

---

## 2. Descripción General del Proyecto

La aplicación es una herramienta escolar multiplataforma que funciona directamente en teléfonos inteligentes con el sistema operativo Android. Sus apuntes y datos de cuenta se almacenan de manera persistente en la nube mediante un backend en tiempo real. 

Además de la gestión local y persistente de apuntes, la aplicación incorpora una funcionalidad inteligente que consulta el clima actual y la humedad del entorno en tiempo real a través de un servicio externo, sugiriendo al estudiante si las condiciones son propicias para el estudio al aire libre o si es mejor optar por un espacio interior y aclimatado.

---

## 3. Público Dirigido

La aplicación está diseñada especialmente para:
*   **Estudiantes de nivel Secundaria, Preparatoria o Universidad:** Quienes cursan múltiples asignaturas simultáneamente y manejan una carga constante de apuntes.
*   **Personas con necesidad de organizar apuntes por materia:** Usuarios que requieren mantener sus notas ordenadas bajo materias específicas (como matemáticas, física, historia, etc.) en lugar de una lista plana y confusa.
*   **Usuarios que buscan guardar apuntes rápidos:** Estudiantes que quieren registrar una idea, tarea o apunte de clase desde su celular de forma inmediata.

### Beneficio para el Público:
El uso constante de SmartNotes permite al estudiante centralizar su material de estudio en un solo dispositivo portátil que siempre lleva consigo, reduciendo el peso de libretas físicas y facilitando la búsqueda inmediata de información clave para tareas o exámenes.

---

## 4. Objetivo de la Aplicación

### Objetivo General:
Desarrollar y poner en funcionamiento una aplicación móvil interactiva para dispositivos Android que facilite la creación, almacenamiento y organización estructurada de notas escolares conectada a servicios en la nube y consumo de APIs externas.

### Objetivos Específicos:
1.  **Crear una interfaz móvil intuitiva y responsiva** que permita a los estudiantes interactuar de manera fluida con su biblioteca de notas escolares.
2.  **Implementar un sistema de autenticación de usuarios y base de datos en la nube** para asegurar la privacidad del usuario y la persistencia de su información.
3.  **Habilitar una clasificación estructurada** para marcar notas como favoritas, fijarlas en la parte superior, categorizarlas por materias académicas o archivarlas.
4.  **Consumir una API REST externa de clima** sin requerir llaves privadas para proporcionar información meteorológica útil al usuario.

---

## 5. Funcionamiento de la Aplicación

El flujo lógico del usuario dentro de la aplicación móvil se describe a continuación:

1.  **Apertura de la App:** El usuario inicia la aplicación en su dispositivo móvil.
2.  **Acceso (Login / Registro):** Si es un usuario nuevo, se registra con su email y contraseña en la pestaña de Registro. Si ya tiene una cuenta, inicia sesión directamente.
3.  **Ingreso al Tablero (Home):** El usuario accede al tablero principal (`Welcome`) donde se le muestra un saludo personalizado con su nombre o correo.
4.  **Consulta de Clima:** La app carga automáticamente los datos de temperatura y humedad mediante la API del clima.
5.  **Búsqueda y Filtros:** El usuario puede usar la barra de búsqueda para encontrar notas específicas o pulsar las categorías de materias para filtrar la pantalla al instante.
6.  **Crear Nueva Nota:** El usuario pulsa el botón flotante **"+"**, selecciona la materia, le asigna un título, ingresa el texto de los apuntes y pulsa **Guardar**.
7.  **Editar Nota Existente:** Al pulsar cualquier tarjeta en el tablero principal, se despliega el editor con la información cargada para su modificación.
8.  **Control de Estados:** Dentro de cada nota, o mediante accesos rápidos en las tarjetas, el usuario puede marcar la nota como *Favorita* (ícono de corazón), *Fijar* (ícono de chincheta) para mantenerla arriba, o *Archivar* (ícono de caja) para guardarla fuera del tablero principal.
9.  **Eliminación de Notas:** Si un apunte ya no es útil, el usuario puede eliminarlo confirmando la acción en un cuadro de diálogo.
10. **Cierre de Sesión:** El usuario puede pulsar el botón de cerrar sesión en la parte superior derecha para salir de forma segura.

---

## 6. Principales Funciones

| Función | Descripción |
| :--- | :--- |
| **Registro de usuario** | Creación de una nueva cuenta mediante correo y contraseña, registrando automáticamente al alumno. |
| **Inicio de sesión** | Validación de credenciales de acceso contra el servicio de autenticación en la nube. |
| **Crear notas** | Formulario para ingresar título, cuerpo del apunte y asociarle una materia específica. |
| **Editar notas** | Carga y modificación en tiempo real de apuntes existentes, actualizando los campos en la base de datos. |
| **Listar notas** | Despliegue en cuadrícula (grid) y listados horizontales en la pantalla principal de los apuntes del alumno. |
| **Buscar notas** | Filtrado interactivo en tiempo real al ingresar palabras clave presentes en el título o contenido. |
| **Filtrar por categorías** | Organización visual mediante materias académicas predefinidas (Matemáticas, Programación, Historia, etc.). |
| **Marcar como favorita** | Opción para etiquetar apuntes importantes y visualizarlos exclusivamente en la sección de favoritos. |
| **Fijar nota** | Mantiene las notas seleccionadas ancladas en la sección superior del tablero para acceso inmediato. |
| **Archivar nota** | Oculta la nota de la pantalla principal sin borrarla permanentemente, permitiendo consultarla en "Archivadas". |
| **Consultar clima (API)** | Consumo automático del clima y humedad de la ubicación del estudiante para ofrecer recomendaciones de estudio. |
| **Cerrar sesión** | Desconexión segura de la cuenta de usuario para proteger la privacidad de la información escolar. |

---

## 7. Tecnologías Utilizadas

| Tecnología | Rol en el Proyecto |
| :--- | :--- |
| **FlutterFlow** | Herramienta utilizada para el maquetado visual, la creación de la interfaz y la estructura básica de navegación. |
| **Flutter / Dart** | SDK y lenguaje de programación para realizar los ajustes finos del código, optimización de peticiones HTTP y compilación. |
| **Supabase** | Backend como servicio (BaaS) en la nube encargado de la autenticación de usuarios y almacenamiento en base de datos. |
| **API Open-Meteo** | API REST pública utilizada para consultar en tiempo real el clima y las condiciones de viento, humedad y temperatura. |
| **Android** | Plataforma móvil de destino donde se ejecuta y prueba el archivo ejecutable compilado (APK). |
| **Antigravity** | Asistente de inteligencia artificial para la depuración de dependencias, estructuración de layouts y documentación. |

---

## 8. Base de Datos

La aplicación utiliza la plataforma en la nube **Supabase** (que corre sobre una base de datos relacional PostgreSQL) para persistir la información. 

### Tabla 1: `profiles` (Perfiles de Usuario)
Almacena la información de perfil asociada a cada cuenta registrada en la aplicación.

*   `id` (Tipo: `uuid`, Clave Primaria) - Vinculado directamente al identificador único de autenticación de Supabase.
*   `display_name` (Tipo: `text`) - Nombre legible del usuario (inicializado con su correo).
*   `email` (Tipo: `text`) - Correo electrónico de contacto.
*   `created_at` (Tipo: `timestamp`) - Fecha y hora de creación de la cuenta.

### Tabla 2: `notes` (Apuntes Escolares)
Almacena cada uno de los apuntes creados por los estudiantes.

*   `id` (Tipo: `uuid`, Clave Primaria) - Identificador único de la nota.
*   `user_id` (Tipo: `uuid`, Clave Foránea) - Relación directa con el ID de la tabla `profiles` para asegurar que cada alumno solo pueda ver y modificar sus propias notas.
*   `title` (Tipo: `text`, Obligatorio) - Título del apunte.
*   `content` (Tipo: `text`) - Cuerpo de texto de la nota escolar.
*   `category` (Tipo: `text`) - Materia asociada (General, Matemáticas, Programación, etc.).
*   `is_favorite` (Tipo: `bool`) - Estado favorito de la nota.
*   `is_pinned` (Tipo: `bool`) - Estado fijado de la nota.
*   `is_archived` (Tipo: `bool`) - Estado archivado de la nota.
*   `created_at` (Tipo: `timestamp`) - Fecha de creación.
*   `updated_at` (Tipo: `timestamp`) - Fecha de última modificación.

---

## 9. API Externa Utilizada

Para cumplir con el requerimiento de consumir un servicio web externo, se integró la API pública de **Open-Meteo**.

*   **Nombre de la API:** Open-Meteo Weather Forecast API.
*   **Tipo de servicio:** API REST accesible mediante protocolo HTTP GET.
*   **Función en la App:** Proporcionar al estudiante el clima actual de Ciudad Victoria, Tamaulipas.
*   **Datos consumidos:** Temperatura en tiempo real (`temperature_2m`), Humedad relativa (`relative_humidity_2m`), Código climático WMO (`weather_code`) y Velocidad del viento (`wind_speed_10m`).
*   **Motivo de Selección:** Es una API de acceso libre y gratuito que no requiere el uso de llaves privadas (API Keys) ni tokens de pago, ideal para proyectos académicos, garantizando un funcionamiento estable y sin problemas de límites de cuota escolares.

---

## 10. Requerimientos de Hardware

### Para el Usuario (Requisitos del Dispositivo):
*   **Mínimos:**
    *   Teléfono inteligente con sistema operativo Android.
    *   Memoria RAM: 2 GB.
    *   Espacio libre en almacenamiento: 50 MB para la instalación.
    *   Conexión activa a Internet (Móvil o Wi-Fi).
*   **Recomendados:**
    *   Teléfono Android con versión 10.0 o superior.
    *   Memoria RAM: 4 GB o superior.
    *   Conexión estable de banda ancha a Internet.

### Para el Entorno de Desarrollo:
*   Computadora personal con sistema operativo Windows (mínimo 8 GB de RAM y procesador Intel Core i5 o equivalente).
*   Teléfono Android conectado mediante depuración USB para pruebas físicas rápidas.

---

## 11. Requerimientos de Software

### Para el Usuario:
*   Sistema operativo Android.
*   Instalación del archivo APK ejecutable del proyecto SmartNotes.

### Para el Desarrollo del Proyecto:
*   **FlutterFlow:** Plataforma web para el diseño visual de pantallas.
*   **Flutter SDK & Dart SDK:** Entornos de desarrollo de código abierto para compilar y empaquetar la aplicación.
*   **Android Studio o Android Command Line Tools:** Necesario para el empaquetado del APK de Android.
*   **Navegador Web:** Para acceder a la consola de administración en la nube de Supabase.
*   **Supabase Client libraries:** Para la sincronización de la base de datos y la gestión del estado de autenticación.

---

## 12. Requerimientos de Financiamiento

Este proyecto fue estructurado utilizando niveles de uso gratuito para facilitar su desarrollo académico. A continuación se detallan los requerimientos financieros reales para el desarrollo escolar frente a un entorno de producción:

| Herramienta / Servicio | Plan Académico (Usado) | Costo de Producción Comercial |
| :--- | :--- | :--- |
| **FlutterFlow** | Plan gratuito (Diseño y exportación). | $30 - $70 USD mensuales (para exportación ilimitada y despliegue directo). |
| **Supabase** | Plan gratuito (Hasta 2 proyectos activos y 500MB de base de datos). | $25 USD mensuales por proyecto (para bases de datos de producción ilimitadas). |
| **API Open-Meteo** | Gratuito (Para uso no comercial y académico). | Planes de pago para millones de consultas diarias. |
| **Hardware de Desarrollo** | Computadora y celular propios. | Inversión única de adquisición de hardware. |
| **Internet** | Conexión local Wi-Fi. | Costo mensual de servicio local de internet. |
| **Publicación en Tienda** | No requerida (Instalación local por APK). | $25 USD de pago único por cuenta de desarrollador en Google Play Store. |

---

## 13. Ventajas de la Aplicación

1.  **Organización Inteligente:** Permite estructurar apuntes escolares por materias en lugar de tener notas genéricas desordenadas.
2.  **Información en la Nube:** Si el teléfono se extravía o se daña, los apuntes escolares están respaldados de forma segura en Supabase y pueden recuperarse al iniciar sesión en otro teléfono.
3.  **Búsqueda Inmediata:** La barra de búsqueda interactiva filtra instantáneamente los apuntes evitando tener que navegar por hojas físicas de libretas.
4.  **Acceso Rápido y Priorización:** Las notas importantes se fijan en la parte superior y las favoritas se agrupan en una pestaña especial para ahorrar tiempo en clase.
5.  **Contexto con API:** Agrega una utilidad complementaria al informarle al alumno el clima actual directamente en el tablero, enriqueciendo la interactividad del sistema.

---

## 14. Limitaciones Actuales

1.  **Dependencia de Internet:** La aplicación requiere conexión activa a internet para poder consultar la base de datos Supabase y la API del clima.
2.  **Sin Sincronización Offline:** Si el usuario no tiene conexión de red, no podrá escribir notas ni consultar sus apuntes locales temporalmente.
3.  **Distribución Limitada:** La aplicación no está publicada en tiendas oficiales (Google Play Store), por lo que debe instalarse de manera externa mediante el APK.
4.  **Dependencia Externa de Clima:** Si los servidores de la API Open-Meteo experimentan fallas de red, la tarjeta de clima mostrará un mensaje de error sin poder dar el reporte actual.
5.  **Edición Básica de Texto:** Los apuntes soportan texto simple en el editor actual, no permitiendo formatos enriquecidos (negritas, cursivas o imágenes dentro del apunte).

---

## 15. Conclusión

El desarrollo de **SmartNotes / MenteVault** ha servido como un proyecto integral para poner en práctica las competencias fundamentales en el desarrollo de aplicaciones móviles contemporáneas. Mediante este proyecto académico, se logró enlazar con éxito una interfaz visual atractiva maquetada en FlutterFlow con un código en Flutter/Dart robusto y bien estructurado.

Se experimentó de primera mano la integración de un backend real en la nube (Supabase), aplicando conceptos de seguridad de base de datos (relación uno a muchos de notas de usuario) y el consumo asíncrono de servicios REST externos. El resultado es un APK de Android funcional, listo para ser implementado por estudiantes en su día a día escolar.

---

## 16. Anexos Sugeridos

Para complementar este documento antes de su impresión o entrega, se recomienda que el estudiante tome e inserte capturas de pantalla de los siguientes estados del proyecto:

1.  **Pantalla de Login:** Vista de acceso cargando la pestaña de *Inicia Sesión*.
2.  **Pantalla de Registro:** Formulario con los datos de creación de cuenta nueva.
3.  **Tablero Principal (Welcome):** Vista de la pantalla de inicio mostrando las notas escolares creadas y los filtros activos.
4.  **Carrusel de Notas Fijadas:** Sección superior de la pantalla principal con notas ancladas.
5.  **Editor de Notas (Creación):** Formulario de creación de una nueva nota con la categoría *"Matemáticas"* seleccionada.
6.  **Editor de Notas (Edición):** Modificación de una nota existente mostrando los toggles activos de favoritos e importancia.
7.  **Tarjeta de Clima (API):** Captura detallada de la sección *"Clima para estudiar"* mostrando los datos meteorológicos actualizados de Ciudad Victoria.
8.  **App Instalada:** Fotografía o captura de la aplicación ejecutándose en un teléfono inteligente real.
9.  **Tablas de Supabase:** Captura de la consola web de Supabase en donde se observen las filas de datos registradas en las tablas `notes` y `profiles`.
