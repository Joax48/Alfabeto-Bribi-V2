# Guía para Desarrolladores — Alfabeto Bribri

Este documento describe la arquitectura, estructura de código, flujo de datos y detalles técnicos del proyecto para que cualquier programador que dé soporte en el futuro pueda entender cómo está montado todo.

---

## Visión general del proyecto

**Alfabeto Bribri** es una aplicación web educativa para aprender el alfabeto de la lengua indígena Bribri de Costa Rica. Permite explorar las letras del alfabeto, escuchar su pronunciación, ver palabras de ejemplo con imágenes y audios, y practicar mediante un juego interactivo.

### Stack tecnológico

| Capa | Tecnología |
|---|---|
| Frontend | React 18 + Vite + Chakra UI |
| Backend | Node.js + Express 5 |
| Base de datos | MySQL 8.x |
| Routing (frontend) | React Router DOM 7 |
| HTTP Client (frontend) | Fetch nativo del navegador |
| ORM / DB Client | mysql2/promise (pool de conexiones) |

---

## Estructura del repositorio

```
Alfabeto-Bribi-V2/
├── AlfabetoBribri/
│   ├── backend/             # API REST en Express
│   ├── frontend/            # SPA en React + Vite
│   └── db/
│       └── Base de Datos Bribi.sql   # Schema + seed completo
├── GUIA_INSTALACION_SERVIDOR.md
├── GUIA_DESARROLLADORES.md
└── package.json             # Scripts del monorepo raíz
```

---

## Backend

### Estructura de archivos

```
backend/
├── server.js          # Punto de entrada: configura Express, middlewares y arranca el servidor
├── db.js              # Pool de conexiones MySQL
├── routes/
│   └── alphabet.js    # Todos los endpoints de la API
├── uploads/           # Archivos estáticos servidos públicamente
│   ├── audios/        # Audios .mp3 organizados por categoría
│   └── imagenes/      # Imágenes organizadas por categoría
├── .env               # Variables de entorno (no se sube al repositorio)
└── .env.example       # Plantilla de variables de entorno
```

### Variables de entorno (backend)

| Variable | Descripción | Ejemplo |
|---|---|---|
| `PORT` | Puerto en el que corre el servidor | `3000` |
| `DB_HOST` | Host de la base de datos | `localhost` |
| `DB_USER` | Usuario de MySQL | `root` |
| `DB_PASSWORD` | Contraseña de MySQL | `secreto123` |
| `DB_NAME` | Nombre de la base de datos | `proyecto_alfabeto` |
| `CORS_ORIGIN` | URL del frontend (para CORS) | `http://localhost:5173` |
| `BASE_URL` | URL pública del propio backend (para construir URLs de archivos) | `http://localhost:3000` |

### Middlewares configurados en `server.js`

- **Helmet**: Agrega headers de seguridad HTTP. Está configurado con `crossOriginResourcePolicy: "cross-origin"` para que el frontend pueda cargar imágenes y audios desde el backend.
- **CORS**: Permite solicitudes solo desde el origen definido en `CORS_ORIGIN`.
- **Rate Limit**: Limita a 100 peticiones por IP cada 15 minutos, aplicado solo a rutas `/api/*`. Los archivos estáticos (`/uploads/*`) no tienen límite.
- **express.static**: Sirve la carpeta `uploads/` en la ruta `/uploads`. Ejemplo: el archivo `uploads/audios/animales/perro.mp3` es accesible en `http://localhost:3000/uploads/audios/animales/perro.mp3`.

### API — Endpoints disponibles

Todas las rutas están definidas en `routes/alphabet.js` y tienen el prefijo `/api`.

---

#### `GET /api/alfabeto`

Devuelve todas las letras del alfabeto Bribri.

**Respuesta exitosa (200):**
```json
[
  { "id": "C-1", "letter": "b", "pronunciation": "como en español", "type": "consonant" },
  { "id": "V-1", "letter": "a", "pronunciation": "vocal abierta", "type": "vowel" },
  { "id": "T-1", "letter": "´", "pronunciation": "tono alto", "type": "tone" }
]
```

**Tipos (`type`):**
- `consonant` — Consonante
- `vowel` — Vocal
- `tone` — Tono

---

#### `GET /api/ejemplos/:letter`

Devuelve los ejemplos de palabras para una letra específica.

**Parámetro:** `:letter` — la letra Bribri como string (máx. 10 caracteres). La búsqueda es **case-sensitive** y usa comparación BINARY en MySQL para respetar los diacríticos.

**Respuesta exitosa (200):**
```json
[
  {
    "id": "uuid-xxxx",
    "word": "bak",
    "audio": "audios/animales/perro.mp3",
    "image": "imagenes/animales/perro.jpg",
    "interpretation": "perro"
  }
]
```

> **Nota:** Las rutas de `audio` e `image` en este endpoint son **relativas**. El frontend las convierte en URLs completas agregando `API_URL` como prefijo usando la carpeta `/uploads/`.

**Errores:**
- `400` — El parámetro `:letter` está vacío o tiene más de 10 caracteres.
- `404` — No existe esa letra en la base de datos.

---

#### `GET /api/ejemplos`

Devuelve todos los ejemplos de la base de datos. Lo usa el módulo de juego para construir preguntas.

**Respuesta exitosa (200):**
```json
[
  {
    "word": "bak",
    "audio": "http://localhost:3000/uploads/audios/animales/perro.mp3",
    "image": "http://localhost:3000/uploads/imagenes/animales/perro.jpg"
  }
]
```

> **Diferencia importante:** Este endpoint devuelve las rutas de audio e imagen como **URLs absolutas** (prepone `BASE_URL` + `/uploads/`), a diferencia del endpoint anterior.

---

### Base de datos

**Nombre:** `proyecto_alfabeto`

#### Tabla `Alfabeto`

| Columna | Tipo | Descripción |
|---|---|---|
| `id` | VARCHAR(50) PK | Identificador. Formato: `C-1`, `V-3`, `T-2` (C=consonante, V=vocal, T=tono) |
| `letter` | VARCHAR(10) | La letra Bribri con posibles diacríticos (ej: `a̠`, `ë`, `tk`) |
| `pronunciation` | VARCHAR(100) | Descripción de la pronunciación en español |
| `type` | VARCHAR(50) | Tipo: `consonant`, `vowel`, `tone` |

#### Tabla `Ejemplos`

| Columna | Tipo | Descripción |
|---|---|---|
| `id` | CHAR(36) PK | UUID v4 |
| `letter_id` | VARCHAR(50) FK | Referencia a `Alfabeto.id` (con `ON DELETE CASCADE`) |
| `word` | VARCHAR(100) | Palabra en Bribri |
| `image` | VARCHAR(255) | Ruta relativa a la imagen: `imagenes/[categoria]/[archivo]` |
| `audio` | VARCHAR(255) | Ruta relativa al audio: `audios/[categoria]/[archivo]` |
| `interpretation` | TEXT | Traducción o interpretación en español |

**Charset:** `utf8mb4_unicode_ci` — obligatorio para que los caracteres especiales del Bribri se guarden correctamente.

**Relación:** Cada ejemplo pertenece a una letra. Si se elimina una letra, sus ejemplos se eliminan en cascada.

#### Categorías de archivos

Los audios e imágenes están organizados en 8 categorías:
`agricultura`, `animales`, `articulos`, `casa`, `comida`, `cuerpohumano`, `herramientas`, `naturaleza`

---

## Frontend

### Estructura de archivos

```
frontend/src/
├── main.jsx              # Punto de entrada de React (monta el árbol de componentes)
├── App.jsx               # Define todas las rutas con React Router
├── api.js                # Exporta la constante API_URL usada en toda la app
├── theme.js              # Configuración del tema de Chakra UI (fuentes, colores, tamaños)
├── Assets/               # Logos, imágenes estáticas y animaciones Lottie
├── Alphabet/
│   ├── Screens/
│   │   ├── Alphabet.jsx  # Pantalla principal del alfabeto
│   │   └── Character.jsx # Detalle de una letra (ejemplos con audio e imagen)
│   └── Components/
│       └── LetterCard.jsx # Tarjeta reutilizable que representa una letra
├── Game/
│   ├── Screens/
│   │   ├── GameHome.jsx  # Selección de modo de juego
│   │   └── Game.jsx      # Lógica y pantalla del juego
│   └── Components/
│       ├── QuestionDisplay.jsx  # Muestra la pregunta actual
│       └── OptionsList.jsx      # Lista de opciones de respuesta
└── Shared/
    ├── Components/
    │   ├── Header.jsx       # Barra de navegación superior
    │   ├── Footer.jsx       # Pie de página
    │   └── ScrollToTop.jsx  # Utilitario: vuelve al inicio al cambiar de ruta
    └── Screens/
        ├── Home.jsx         # Página de inicio / landing
        ├── Resource.jsx     # Recursos e historia del pueblo Bribri
        ├── AboutUs.jsx      # Información sobre el equipo TC-625
        └── Credits.jsx      # Créditos del proyecto
```

### Variables de entorno (frontend)

| Variable | Descripción | Ejemplo |
|---|---|---|
| `VITE_API_URL` | URL base del backend | `http://localhost:3000` |

Esta variable es usada en `src/api.js`:
```javascript
export const API_URL = import.meta.env.VITE_API_URL ?? "http://localhost:3000";
```

> Todas las llamadas a la API y todas las URLs de archivos estáticos se construyen usando `API_URL` como base.

### Rutas de la aplicación

Definidas en `App.jsx` con React Router DOM:

| Ruta | Componente | Descripción |
|---|---|---|
| `/` | `Home` | Página de inicio |
| `/alfabeto` | `Alphabet` | Explorador del alfabeto completo |
| `/caracter/:letra` | `Character` | Detalle de una letra con ejemplos |
| `/aprende` | `GameHome` | Selección del modo de juego |
| `/juego/:gameMode` | `Game` | Pantalla de juego |
| `/recurso` | `Resource` | Recursos históricos sobre el Bribri |
| `/creditos` | `Credits` | Créditos |
| `/tc-625` | `AboutUs` | Información del equipo |

### Manejo de caracteres especiales

El Bribri usa diacríticos que algunos navegadores y fuentes no manejan bien. Por eso:

- Se usa la librería **grapheme-splitter** para dividir strings respetando los grafemas compuestos (ej: `a̠` es un solo grafema aunque ocupa 2 caracteres Unicode).
- La fuente usada en toda la app es **Arial**, especificada en el `<head>` del `index.html` y en `theme.js`.

### Tema de Chakra UI

El archivo `theme.js` extiende el tema base de Chakra UI con:
- **Fuente:** Arial para todo el sitio.
- **Modo:** Solo modo claro (`initialColorMode: "light"`, `useSystemColorMode: false`).
- **Tamaños de fuente personalizados:** xs (0.9rem), sm (1rem), md (1.2rem), lg (1.4rem), xl (1.6rem), 2xl (2rem), 3xl (2.5rem), 4xl (3rem), 5xl (3.5rem), 6xl (4.5rem).

---

## Flujo de datos — ejemplo completo

Este es el flujo cuando un usuario entra a la página de una letra (ej: `/caracter/b`):

1. React Router detecta la ruta `/caracter/:letra` y renderiza el componente `Character.jsx`.
2. `Character.jsx` lee el parámetro `letra` de la URL (en este caso `"b"`).
3. El componente hace un `fetch` a `${API_URL}/api/ejemplos/b`.
4. El backend recibe la petición, valida el parámetro, y consulta MySQL:
   ```sql
   SELECT e.id, e.word, e.audio, e.image, e.interpretation
   FROM Ejemplos e
   JOIN Alfabeto a ON e.letter_id = a.id
   WHERE BINARY a.letter = 'b';
   ```
5. MySQL devuelve los ejemplos. El backend los envía como JSON.
6. El frontend construye la URL completa de cada audio/imagen:
   - `audio` del backend: `audios/animales/perro.mp3`
   - URL final: `http://localhost:3000/uploads/audios/animales/perro.mp3`
7. Se renderizan las tarjetas de ejemplos con imagen, palabra y botón de audio.

---

## Módulo de juego

El juego vive en `Game/Screens/Game.jsx`. Funciona así:

1. Al cargar, hace un `fetch` a `GET /api/ejemplos` que devuelve **todos** los ejemplos con URLs absolutas.
2. Según el `gameMode` en la URL (parámetro de ruta), el juego construye preguntas de diferente tipo.
3. Para cada pregunta, muestra un conjunto de opciones (correcta + distractores aleatorios).
4. Lleva registro de aciertos/errores y muestra confetti (librería `react-confetti`) al completar correctamente.

---

## Cómo agregar contenido nuevo

### Agregar una nueva letra

1. En MySQL Workbench, inserta en la tabla `Alfabeto`:
   ```sql
   INSERT INTO proyecto_alfabeto.Alfabeto (id, letter, pronunciation, type)
   VALUES ('C-22', 'nueva_letra', 'descripción de pronunciación', 'consonant');
   ```
   > El `id` debe seguir la convención: `C-` para consonantes, `V-` para vocales, `T-` para tonos.

### Agregar un ejemplo a una letra

1. Copia el archivo de imagen a `backend/uploads/imagenes/[categoria]/nombre.jpg`.
2. Copia el archivo de audio a `backend/uploads/audios/[categoria]/nombre.mp3`.
3. Inserta en la tabla `Ejemplos`:
   ```sql
   INSERT INTO proyecto_alfabeto.Ejemplos (id, letter_id, word, image, audio, interpretation)
   VALUES (
     UUID(),
     'C-1',
     'palabra_bribri',
     'imagenes/categoria/nombre.jpg',
     'audios/categoria/nombre.mp3',
     'traducción en español'
   );
   ```
   > Las rutas en `image` y `audio` son **relativas a la carpeta `uploads/`** y sin barra inicial.

---

## Scripts disponibles

### Desde la raíz del monorepo

```bash
npm run dev:server   # Inicia el backend con nodemon (auto-reload)
npm run dev:web      # Inicia el frontend con Vite
```

### Desde `backend/`

```bash
npm run dev    # Nodemon — reinicia al guardar cambios
npm start      # Node directo — para producción
```

### Desde `frontend/`

```bash
npm run dev      # Servidor de desarrollo Vite (http://localhost:5173)
npm run build    # Compila para producción → genera carpeta dist/
npm run preview  # Sirve el build de producción localmente para probar
npm run lint     # Corre ESLint
```

---

## Consideraciones de seguridad relevantes

- **CORS estricto:** Solo el origen definido en `CORS_ORIGIN` puede hacer peticiones al backend.
- **Rate limiting:** 100 req / 15 min por IP en todas las rutas `/api/*`. Si se requiere más, ajustar en `server.js`.
- **Helmet:** Headers de seguridad activos. Si el frontend y backend cambian de dominio, revisar la política `crossOriginResourcePolicy`.
- **El archivo `.env` nunca debe subirse a Git** — está en `.gitignore`. Si se filtra, cambiar la contraseña de MySQL inmediatamente.
- **Validación de parámetros:** El endpoint `/api/ejemplos/:letter` valida que el parámetro exista y tenga máximo 10 caracteres antes de hacer la consulta.

---

## Decisiones de diseño importantes

- **Por qué mysql2 y no un ORM (Sequelize, Prisma):** El esquema es simple y estático; las queries son directas y comprensibles. Agregar un ORM sería complejidad innecesaria.
- **Por qué BINARY en la búsqueda de letras:** El Bribri tiene letras con diacríticos (`a̠`, `ë`) que MySQL trataría como equivalentes de sus versiones sin diacrítico en una comparación normal. `BINARY` hace la comparación byte a byte, lo que garantiza exactitud.
- **Por qué los audios e imágenes están en el backend y no en un CDN:** Facilita la instalación en un servidor local sin dependencias externas. Si el tráfico crece, migrar a un CDN como Cloudflare R2 o AWS S3 y actualizar `BASE_URL`.
- **Por qué el frontend está en Vercel:** Es la forma más simple de servir una SPA con React Router (requiere reescribir todas las rutas a `index.html`, que ya está configurado en `vercel.json`).
- **Por qué Arial:** Es la única fuente ampliamente disponible que renderiza correctamente todos los diacríticos del Bribri sin configuración adicional de fuentes web.
