# Guía de Instalación y Despliegue — Alfabeto Bribri

Este documento explica cómo instalar, configurar y dejar corriendo el proyecto **Alfabeto Bribri** en un servidor o computadora nueva desde cero.

---

## Requisitos previos

Antes de empezar, instala lo siguiente en el servidor:

### 1. Node.js (versión 18 o superior)
- Descárgalo desde: https://nodejs.org
- Selecciona la versión **LTS** (Long Term Support).
- Para verificar que quedó instalado, abre una terminal y ejecuta:
  ```
  node --version
  npm --version
  ```
  Deben mostrar números de versión sin errores.

### 2. MySQL 8.x
- Descárgalo desde: https://dev.mysql.com/downloads/mysql/
- Durante la instalación te pedirá crear una contraseña para el usuario `root`. **Anótala**, la vas a necesitar.
- Instala también **MySQL Workbench** (viene incluido en el instalador de MySQL o se descarga aparte desde el mismo sitio).

### 3. Git (opcional, para clonar el repositorio)
- Descárgalo desde: https://git-scm.com

---

## Paso 1 — Obtener el código

Si tienes el código como archivo comprimido (ZIP), descomprímelo en una carpeta de tu elección, por ejemplo:

```
C:\Proyectos\Alfabeto-Bribi-V2\
```

Si vas a clonarlo con Git:
```bash
git clone <url-del-repositorio>
```

A partir de ahora, todos los pasos asumen que estás dentro de la carpeta raíz del proyecto (`Alfabeto-Bribi-V2`).

---

## Paso 2 — Configurar la base de datos en MySQL Workbench

### 2.1 Conectarse a MySQL

1. Abre **MySQL Workbench**.
2. En la pantalla principal verás una conexión llamada `Local instance MySQL80` (o similar). Haz doble clic sobre ella.
3. Ingresa la contraseña del usuario `root` que definiste durante la instalación.

### 2.2 Importar la base de datos

El proyecto incluye un archivo SQL completo con la estructura y todos los datos necesarios. Está ubicado en:

```
AlfabetoBribri/db/Base de Datos Bribi.sql
```

Para importarlo:

1. En MySQL Workbench, ve al menú **Server → Data Import**.
2. Selecciona la opción **Import from Self-Contained File**.
3. Haz clic en los tres puntos (`...`) y navega hasta el archivo `Base de Datos Bribi.sql`.
4. En la sección **Default Schema to be Imported To**, haz clic en **New** y escribe el nombre: `proyecto_alfabeto`.
5. Haz clic en **Start Import** y espera a que termine.
6. Cuando diga `Import completed`, la base de datos quedó lista.

### 2.3 Verificar que funcionó

En MySQL Workbench, en el panel izquierdo (**Schemas**), busca y expande `proyecto_alfabeto`. Deberías ver dos tablas:
- `Alfabeto` — contiene las letras del alfabeto Bribri.
- `Ejemplos` — contiene palabras de ejemplo con referencias a imágenes y audios.

---

## Paso 3 — Configurar el backend

Navega a la carpeta del backend:
```
AlfabetoBribri/backend/
```

### 3.1 Crear el archivo de variables de entorno

Copia el archivo de ejemplo y renómbralo:

**En Windows:**
```
copy .env.example .env
```

**En Linux/Mac:**
```
cp .env.example .env
```

### 3.2 Editar el archivo `.env`

Abre el archivo `.env` con cualquier editor de texto (Bloc de notas, VS Code, etc.) y llena los valores:

```env
PORT=3000
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=TU_CONTRASEÑA_DE_MYSQL_AQUI
DB_NAME=proyecto_alfabeto
CORS_ORIGIN=http://localhost:5173
BASE_URL=http://localhost:3000
```

> **Importante:** Reemplaza `TU_CONTRASEÑA_DE_MYSQL_AQUI` con la contraseña real del usuario `root` de MySQL que definiste en la instalación.

> **Si vas a correr esto en producción (servidor real con dominio):** Cambia `CORS_ORIGIN` por la URL del frontend (por ejemplo `https://midominio.com`) y `BASE_URL` por la URL del backend (por ejemplo `https://api.midominio.com`).

### 3.3 Instalar dependencias del backend

Desde la carpeta `AlfabetoBribri/backend/`, ejecuta:
```bash
npm install
```
Esto descargará todas las librerías necesarias. Puede tomar un par de minutos.

---

## Paso 4 — Copiar los archivos estáticos (imágenes y audios)

El backend sirve las imágenes y audios del proyecto. Estos archivos deben estar en la carpeta:

```
AlfabetoBribri/backend/uploads/
```

Esta carpeta contiene:
```
uploads/
├── audios/
│   ├── agricultura/
│   ├── animales/
│   ├── articulos/
│   ├── casa/
│   ├── comida/
│   ├── cuerpohumano/
│   ├── herramientas/
│   └── naturaleza/
└── imagenes/
    ├── agricultura/
    ├── animales/
    ├── articulos/
    ├── casa/
    ├── comida/
    ├── cuerpohumano/
    ├── herramientas/
    └── naturaleza/
```

> **Nota:** Esta carpeta no está incluida en el repositorio de Git (está en el `.gitignore`). Asegúrate de copiarla manualmente al servidor desde el equipo de desarrollo.

---

## Paso 5 — Configurar el frontend

Navega a la carpeta del frontend:
```
AlfabetoBribri/frontend/
```

### 5.1 Crear el archivo de variables de entorno

**En Windows:**
```
copy .env.example .env
```

**En Linux/Mac:**
```
cp .env.example .env
```

### 5.2 Editar el archivo `.env` del frontend

```env
VITE_API_URL=http://localhost:3000
```

> **Si el backend corre en un servidor real:** Cambia esta URL por la dirección pública del backend, por ejemplo: `https://api.midominio.com`

### 5.3 Instalar dependencias del frontend

```bash
npm install
```

---

## Paso 6 — Levantar los servidores

### Modo desarrollo (para probar localmente)

Necesitas **dos terminales abiertas al mismo tiempo**.

**Terminal 1 — Backend:**
```bash
cd AlfabetoBribri/backend
npm run dev
```
Deberías ver: `Servidor seguro en http://localhost:3000`

**Terminal 2 — Frontend:**
```bash
cd AlfabetoBribri/frontend
npm run dev
```
Deberías ver algo como:
```
  ➜  Local:   http://localhost:5173/
```

Abre el navegador en `http://localhost:5173` y verifica que la página carga correctamente.

---

## Paso 7 — Verificar que todo está cargado correctamente (script de diagnóstico)

El proyecto incluye un script que revisa automáticamente que cada palabra de ejemplo en la base de datos tenga su imagen y audio en los lugares correctos, tanto en disco como accesibles por HTTP.

**¿Qué verifica exactamente?**
- Que cada ejemplo en `Ejemplos` tiene su letra correspondiente en `Alfabeto` (integridad de la base de datos).
- Que el archivo de imagen existe físicamente en la carpeta `uploads/`.
- Que el archivo de audio existe físicamente en la carpeta `uploads/`.
- Que la imagen es accesible por HTTP a través del servidor.
- Que el audio es accesible por HTTP a través del servidor.
- Que las rutas guardadas en la base de datos tienen el formato correcto.

**Requisito:** El backend debe estar corriendo antes de ejecutar este script (el script hace peticiones HTTP al servidor).

**Cómo ejecutarlo:**

Abre una terminal nueva (dejando el backend corriendo en otra), ve a la carpeta del backend y ejecuta:

```bash
cd AlfabetoBribri/backend
node tests/fullCheck.js
```

**Cómo interpretar la salida:**

El script imprime cada palabra que está verificando. Si todo está bien, verás algo así:

```
Iniciando validación de datos...

Verificando: bak

Verificando: chirr

Verificando: siõ

...
================================
Validación completada sin errores
```

Si hay problemas, verás líneas con `ERROR` o `ADVERTENCIA` indicando exactamente qué falló y cuál archivo:

```
Verificando: michi

ERROR: Imagen no existe -> uploads/imagenes/animales/michi.jpg
ERROR: Audio no accesible -> http://localhost:3000/uploads/audios/animales/michi.mp3

================================
Se encontraron 2 errores
```

**Cómo resolver los errores que aparezcan:**

| Mensaje de error | Qué significa | Solución |
|---|---|---|
| `ERROR: Imagen no existe` | El archivo de imagen no está en la carpeta `uploads/` | Copia el archivo faltante a `backend/uploads/imagenes/[categoria]/` |
| `ERROR: Audio no existe` | El archivo de audio no está en la carpeta `uploads/` | Copia el archivo faltante a `backend/uploads/audios/[categoria]/` |
| `ERROR: Imagen no accesible` | El archivo existe pero el servidor no lo sirve | Verifica que el backend está corriendo y que la carpeta `uploads/` está dentro de `backend/` |
| `ERROR: Audio no accesible` | Ídem para audio | Ídem |
| `ERROR: FK inválida` | Un ejemplo apunta a una letra que no existe | Revisar la base de datos: el `letter_id` del ejemplo no tiene correspondencia en `Alfabeto` |
| `ADVERTENCIA: Ruta sospechosa` | La ruta guardada en la DB no empieza con `uploads/` | Corregir el valor directamente en la tabla `Ejemplos` en MySQL Workbench |

> **Tip:** Si el script reporta `0 errores`, la instalación está completa y todos los archivos están en su lugar.

---

## Paso 8 — Dejar el backend corriendo en producción (con PM2)

> Ejecuta el script del Paso 7 antes de configurar PM2 para confirmar que todo funciona correctamente en desarrollo primero.

Para que el servidor no se detenga cuando cierres la terminal, instala **PM2** (gestor de procesos para Node.js):

```bash
npm install -g pm2
```

Luego, desde la carpeta `AlfabetoBribri/backend/`, inicia el servidor con PM2:

```bash
pm2 start server.js --name "alfabeto-bribri-backend"
```

Comandos útiles de PM2:
```bash
pm2 list                          # Ver procesos corriendo
pm2 logs alfabeto-bribri-backend  # Ver los logs del servidor
pm2 restart alfabeto-bribri-backend  # Reiniciar el servidor
pm2 stop alfabeto-bribri-backend  # Detener el servidor
pm2 startup                       # Configurar para que inicie al arrancar el sistema
pm2 save                          # Guardar la lista de procesos para que sobreviva reinicios
```

---

## Paso 9 — Construir y desplegar el frontend en producción

Si el frontend va a estar en Vercel (recomendado) o en un servidor propio, primero compila:

```bash
cd AlfabetoBribri/frontend
npm run build
```

Esto genera una carpeta `dist/` con los archivos estáticos listos para servir.

### Opción A — Vercel (recomendado para el frontend)
El proyecto ya tiene un archivo `vercel.json` configurado. Solo conecta el repositorio en [vercel.com](https://vercel.com) y configura la variable de entorno `VITE_API_URL` apuntando a la URL pública del backend.

### Opción B — Servir con el propio backend
Si quieres que un solo servidor sirva todo, copia el contenido de `dist/` a alguna ruta pública que el backend pueda servir con `express.static`.

---

## Resumen de puertos y URLs

| Componente | Puerto por defecto | URL local |
|---|---|---|
| Backend (API) | 3000 | http://localhost:3000 |
| Frontend (dev) | 5173 | http://localhost:5173 |
| MySQL | 3306 | localhost:3306 |

---

## Verificación rápida — ¿Todo funciona?

1. MySQL Workbench conecta a `localhost` sin errores.
2. La tabla `Alfabeto` tiene datos (ejecuta `SELECT * FROM proyecto_alfabeto.Alfabeto;` en Workbench).
3. El backend responde: abre `http://localhost:3000/api/alfabeto` en el navegador y debe devolver un JSON con letras.
4. El frontend carga en `http://localhost:5173` y muestra el alfabeto Bribri sin errores en la consola.

---

## Solución de problemas comunes

| Problema | Causa probable | Solución |
|---|---|---|
| `Error: connect ECONNREFUSED` | MySQL no está corriendo | Inicia el servicio MySQL desde el Panel de Control de Servicios de Windows o ejecuta `sudo service mysql start` en Linux |
| `ER_ACCESS_DENIED_ERROR` | Contraseña incorrecta en `.env` | Revisa el campo `DB_PASSWORD` en `AlfabetoBribri/backend/.env` |
| `ER_BAD_DB_ERROR` | La base de datos no existe | Repite el Paso 2 para importar el SQL |
| La página carga pero no muestra datos | El frontend no llega al backend | Verifica que `VITE_API_URL` en el `.env` del frontend apunte al puerto correcto del backend |
| Imágenes o audios no cargan | Carpeta `uploads/` ausente | Copia la carpeta `uploads/` al directorio `AlfabetoBribri/backend/` |
| Puerto 3000 ya está en uso | Otro proceso usa ese puerto | Cambia `PORT` en el `.env` del backend o detén el proceso que ocupa el puerto |
