# Guía de Integración de API en FlutterFlow: Clima para Estudiar

Esta guía detalla los pasos exactos para replicar la funcionalidad de consumo de la API de clima de **Open-Meteo** para Ciudad Victoria, Tamaulipas, dentro de **FlutterFlow**.

---

## 1. Configuración de la API Call

En el panel izquierdo de FlutterFlow, navega a **API Calls** e ingresa la siguiente configuración:

*   **API Call Name:** `GetStudyWeather`
*   **Method Type:** `GET`
*   **API URL (Endpoint Base):** `https://api.open-meteo.com/v1/forecast`
*   **Query Parameters (Parámetros de Consulta):**
    Añade los siguientes parámetros clave-valor:
    1.  `latitude` = `23.7369` (Tipo: `Double`)
    2.  `longitude` = `-99.1411` (Tipo: `Double`)
    3.  `current` = `temperature_2m,relative_humidity_2m,weather_code,wind_speed_10m` (Tipo: `String`)
    4.  `timezone` = `auto` (Tipo: `String`)

*   **Headers:** No requiere (Open-Meteo es una API pública y no requiere API Keys ni autenticación especial).

### Probar la API Call:
1.  Haz clic en la pestaña **Response & Test**.
2.  Presiona el botón **Test API Call**.
3.  Valida que retorne un código de respuesta HTTP `200 OK` y el cuerpo JSON correspondiente.

---

## 2. Definición de JSON Paths (Variables de Salida)

En la sección **JSON Paths** dentro de la configuración de la llamada en FlutterFlow, define las siguientes rutas para extraer los valores de clima:

| Nombre Sugerido del Path | JSON Path (Expression) | Tipo de Dato | Propósito |
| :--- | :--- | :--- | :--- |
| `temp` | `$.current.temperature_2m` | `Double` | Temperatura actual (en °C) |
| `humidity` | `$.current.relative_humidity_2m` | `Integer` | Humedad relativa (en %) |
| `wind_speed` | `$.current.wind_speed_10m` | `Double` | Velocidad del viento (en km/h) |
| `weather_code` | `$.current.weather_code` | `Integer` | Código meteorológico WMO |
| `time` | `$.current.time` | `String` | Fecha/Hora de la última medición |

*Haz clic en **Save** en la parte superior derecha tras definir las rutas.*

---

## 3. Diseño e Inserción de la Tarjeta en la Página `Welcome`

### Ubicación del Widget:
En el árbol de widgets de la página `Welcome` (Dashboard), arrastra e inserta el componente inmediatamente **debajo del buscador (Search Bar)** y **antes de la barra de filtros de estado**.

### Estructura de Widgets recomendada en FlutterFlow:
1.  **Container** (Tarjeta del Clima)
    *   *Dimensiones:* Ancho `double.infinity`, Padding `20px` lateral, `8px` vertical.
    *   *Decoración:* Color de fondo igual a `secondaryBackground` (Blanco en tema claro, gris oscuro en tema oscuro). Esquinas redondeadas a `16px`. Borde exterior de `1px` en color `alternate`. Sombra suave (`sm` o `md`).
    *   *Hijo:* **Column** (con padding interno de `16px`)
        *   **Row 1 (Título y Ubicación):**
            *   **Row (Izquierda):**
                *   *Icon:* Cambia dinámicamente según el `weather_code` o usa `wb_sunny_rounded` por defecto.
                *   *Text:* "Clima para estudiar" (Fuente `Outfit`, Peso `Bold`, tamaño `16px`, color `primaryText`).
            *   **Text (Derecha):** "Ciudad Victoria, Tam." (Fuente `Outfit`, tamaño `12px`, color `secondaryText`).
        *   **Row 2 (Datos del Clima):**
            *   **Column (Izquierda - Temperatura):**
                *   *Text (Valor Temp):* Enlaza al JSON path `temp` agregándole el sufijo `"°C"` (ej. `28.4°C`). Fuente `Outfit`, `Bold`, tamaño `32px`.
                *   *Text (Clima desc):* Condiciona según el `weather_code` (ej. "Despejado", "Parcialmente nublado", etc.) usando una función condicional simple en FlutterFlow.
            *   **Column (Derecha - Detalles):**
                *   *Row (Humedad):* Icono `water_drop_outlined` + Text con formato: `Humedad: [humidity]%`.
                *   *Row (Viento):* Icono `air_rounded` + Text con formato: `Viento: [wind_speed] km/h`.
        *   **Divider** (Línea horizontal divisora).
        *   **Row 3 (Recomendación y Actualización):**
            *   **Column:**
                *   *Text (Sugerencia):* Muestra un texto condicional o estático: *"Planea tu sesión de estudio según el clima actual."*
                *   *Text (Hora - Alineado a la derecha):* Enlaza al JSON path `time` y aplícale un formateador de fecha en FlutterFlow (`DateTime Format` -> `Custom: dd MMM, HH:mm`).

---

## 4. Lógica de Consulta: Backend Query y Estados en FlutterFlow

Para consumir la API y gestionar los estados de carga y error:

### A. Carga de Datos (Backend Query)
1.  Selecciona el **Container** de la Tarjeta del Clima.
2.  En el panel de propiedades derecho, ve a **Backend Query**.
3.  Selecciona **Add Query** -> Tipo: **API Call**.
4.  Elige la llamada que creaste: `GetStudyWeather`.
5.  Deja activado **Default Action** (para que se cargue automáticamente al iniciar la página).

### B. Gestión de Carga (Loading State)
*   En la misma configuración de la Backend Query, puedes configurar el widget que se muestra mientras se carga el clima.
*   Selecciona mostrar un **Shimmer** o un **CircularProgressIndicator** centrado en lugar de la tarjeta completa.

### C. Gestión de Errores (Error/Empty State)
*   En caso de fallo de red, FlutterFlow permite definir un estado alterno.
*   Si la llamada a la API falla, puedes usar un **Conditional Visibility** en un contenedor secundario que muestre un texto con el error (ej: *"Error al cargar el clima."*) y un botón de refrescar que ejecute la acción de **Rebuild Current Page**.

---

## 5. Justificación Académica para Documentación Escolar

Al presentar esta app en clase, puedes justificar la adición de esta API externa con los siguientes puntos teóricos:

1.  **Modularidad y Arquitectura de Software:** Demuestra cómo la app desacopla el almacenamiento local persistente (Supabase) del consumo de microservicios en tiempo real de terceros (Open-Meteo), utilizando diferentes capas de datos.
2.  **Experiencia de Usuario Contextual (Context-Aware UX):** La app no sólo lista apuntes, sino que proporciona contexto físico al estudiante. Ofrecer sugerencias basadas en la temperatura (ej: estudiar en interiores si hay calor extremo) promueve un diseño centrado en el bienestar del usuario.
3.  **Consumo Eficiente de Recursos (REST HTTP GET):** Se implementa una consulta HTTP REST estándar con codificación JSON, optimizando el payload de red al solicitar únicamente las variables climáticas necesarias (`temperature_2m`, `relative_humidity_2m`, etc.).
