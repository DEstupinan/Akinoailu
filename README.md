# Akinoailu

Akinoailu es un juego de adivinanza de personajes inspirado en Akinator. El jugador piensa en un personaje y responde preguntas de sí o no; el motor reduce los candidatos y decide qué preguntar o cuándo adivinar.

Combina **React**, **SWI-Prolog** y **PostgreSQL** con un backend declarativo: Prolog realiza toda la inferencia y PostgreSQL solo persiste los datos.

## Arquitectura

| Capa | Responsabilidad |
| --- | --- |
| Frontend (React + Vite) | Presenta la partida, registra las respuestas y consume la API HTTP. |
| Motor (SWI-Prolog) | Coordina la inferencia, decide el siguiente paso y selecciona la pregunta que minimiza el peor grupo de candidatos. |
| Persistencia (PostgreSQL) | Almacena entidades, atributos y sus relaciones. Prolog accede a los datos mediante ODBC. |

Módulos del backend:

- `main.pl`: punto de entrada; carga el conocimiento y arranca el servidor HTTP.
- `api.pl`: endpoint HTTP, validación de entradas JSON, decisión del siguiente paso y serialización de acciones.
- `logica/conocimiento.pl`: carga PostgreSQL a hechos en memoria mediante ODBC.
- `logica/inferencia.pl`: atributos verdaderos de cada entidad, con reglas de inferencia.
- `logica/filtrado.pl`: candidatos compatibles con las respuestas.
- `logica/estadisticas.pl`: total de candidatos y distribución por atributo.
- `logica/preguntas.pl`: selección de la pregunta que mejor divide los candidatos.

El conocimiento vive en las tablas `entidades`, `atributos` y `entidad_atributo`, y la selección de preguntas se basa en cuántos candidatos responderían sí o no a cada atributo.

**Modelo de mundo cerrado:** una relación presente entre entidad y atributo significa SÍ, y su ausencia significa NO; por tanto, la cobertura de las relaciones almacenadas condiciona la precisión del juego.

## Requisitos

- Docker Desktop (o Docker Engine con Compose).
- SWI-Prolog con las bibliotecas HTTP y ODBC.
- Node.js **20.19 o superior de la rama 20**, o **22.12 o superior**, y npm (requisito de Vite 8).
- Gestor ODBC con el controlador PostgreSQL (psqlODBC) de la misma arquitectura que SWI-Prolog.
- Un DSN de sistema llamado `akinoailu_dsn`.

PostgreSQL 17 corre dentro del contenedor definido en `docker-compose.yml`; no hace falta instalarlo en el equipo.

## Puesta en marcha

### 1. Clonar y configurar el entorno

```bash
git clone --branch develop https://github.com/DEstupinan/Akinoailu.git
cd Akinoailu
cp .env.example .env        # en PowerShell: Copy-Item .env.example .env
```

Edita `.env` con estas variables:

```dotenv
POSTGRES_USER=akinoailu_app
POSTGRES_PASSWORD=akinoailu_local_password
POSTGRES_DB=akinoailu_db
```

> **Importante:** `backend/logica/conocimiento.pl` usa el DSN `akinoailu_dsn` con el usuario `akinoailu_app` y la contraseña `akinoailu_local_password` fijados en el código. La contraseña de `.env.example` es distinta, así que debe ajustarse para que coincida: las variables `DB_*` del ejemplo no configuran por sí solas la conexión ODBC del backend.

### 2. DSN ODBC

Crea un DSN de sistema con estos parámetros:

| Parámetro | Valor |
| --- | --- |
| Controlador | PostgreSQL Unicode (o el nombre del controlador psqlODBC instalado) |
| Servidor | `127.0.0.1` |
| Puerto | `5433` |
| Base de datos | `akinoailu_db` |

En Windows, créalo desde el Administrador de orígenes de datos ODBC de la misma arquitectura que SWI-Prolog. En Linux/WSL, instala unixODBC y psqlODBC y registra el DSN en `/etc/odbc.ini` o `~/.odbc.ini`; el valor de `Driver` debe coincidir con el nombre registrado en el sistema:

```ini
[akinoailu_dsn]
Driver=PostgreSQL Unicode
Servername=127.0.0.1
Port=5433
Database=akinoailu_db
```

### 3. Iniciar PostgreSQL

```bash
docker compose up -d db
docker compose ps
docker compose logs db
```

Los scripts de `db/init/` crean el esquema y cargan el catálogo inicial **solo cuando el volumen se crea por primera vez**. Para reconstruir la base desde cero, ejecuta `docker compose down -v` y vuelve a iniciar el servicio: **este comando elimina el volumen y todos los datos almacenados en él**.

### 4. Iniciar el backend Prolog

```bash
cd backend
swipl -s main.pl -g main
```

El servidor queda disponible en `http://localhost:8000` y conecta con PostgreSQL a través del DSN ODBC configurado.

### 5. Iniciar el frontend

```bash
cd frontend
npm ci
npm run dev
```

Vite sirve en [http://localhost:5173](http://localhost:5173) y redirige las peticiones a `/api` mediante proxy hacia el backend en `http://127.0.0.1:8000`.

## API del juego

```http
POST /api/siguiente
Content-Type: application/json
```

El cuerpo contiene la lista completa de respuestas registradas durante la partida. Cada elemento identifica el id numérico del atributo y el valor contestado:

```json
{
  "respuestas": [
    { "clave": 1, "valor": "no" },
    { "clave": 132, "valor": "si" }
  ]
}
```

Para comenzar una partida se envía una lista vacía: `{"respuestas":[]}`.

La respuesta indica la acción decidida por el motor (`tipo`):

- `preguntar`: incluye `clave` (id numérico del atributo) y el texto de la pregunta.
- `adivinar`: incluye el identificador y el nombre del personaje.
- `sin_preguntas`: no queda una pregunta disponible que divida a los candidatos.
- `sin_candidatos`: las respuestas no dejan personajes compatibles.

## Comandos útiles

Desde `frontend/`:

```bash
npm run build
npm run lint
```

Para detener los servicios, desde la raíz:

```bash
docker compose down
```

Este comando detiene y elimina el contenedor, pero conserva el volumen de PostgreSQL.

## Estado del proyecto

El flujo principal de preguntas y adivinanza está implementado. La incorporación de personajes, el aprendizaje de nuevos atributos tras una adivinanza fallida y las mejoras adicionales de estrategia están previstos para etapas posteriores.
