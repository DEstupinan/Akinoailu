# Akinoailu

Akinoailu es un juego de adivinanza de personajes inspirado en Akinator. El jugador piensa en un personaje y responde preguntas de sí o no; el motor utiliza el catálogo de personajes y atributos para reducir los candidatos y decidir qué preguntar o cuándo adivinar.

El proyecto combina **React**, **SWI-Prolog** y **PostgreSQL**, con una arquitectura cliente-servidor y un backend de enfoque declarativo.

## Arquitectura

| Capa | Responsabilidad |
| --- | --- |
| Frontend (React + Vite) | Presenta la partida, registra las respuestas y consume la API HTTP. |
| Motor (SWI-Prolog) | Coordina la inferencia, decide el siguiente paso y aplica la estrategia minimax para seleccionar preguntas. |
| Persistencia (PostgreSQL) | Almacena entidades, atributos y sus relaciones. Prolog accede a los datos mediante ODBC. |

El backend está organizado en módulos:

- `motor.pl`: punto de entrada y arranque del servidor.
- `api.pl`: endpoint HTTP, validación de entradas JSON y serialización de acciones.
- `interfaz.pl`: orquestación de cada paso de la partida.
- `db.pl`: consultas a PostgreSQL, filtrado de candidatos y cálculo de estadísticas.
- `estrategia.pl`: elección de la pregunta que minimiza el tamaño del peor grupo resultante.

El conocimiento se modela en las tablas `entidades`, `atributos` y `entidad_atributo`. La selección de preguntas se realiza a partir de las cantidades de candidatos que responderían sí o no a cada atributo.

### Modelo de conocimiento

El catálogo utiliza un **modelo abierto**: una relación explícita en `entidad_atributo` representa un dato conocido (`valor = TRUE` para SÍ y `valor = FALSE` para NO). La ausencia de relación siempre representa DESCONOCIDO.

## Requisitos

- Docker Engine o Docker Desktop con Docker Compose.
- SWI-Prolog con las bibliotecas HTTP y ODBC disponibles.
- Node.js **20.19 o superior de la rama 20**, o **22.12 o superior**, y npm (requisito de Vite 8).
- Un gestor ODBC y el controlador PostgreSQL ODBC (psqlODBC) compatible con la arquitectura de SWI-Prolog.
- Un DSN ODBC llamado `akinoailu_dsn`.

PostgreSQL 17 se ejecuta dentro del contenedor definido en `docker-compose.yml); no hace falta instalarlo directamente en el equipo.

## Configuración inicial

### 1. Clonar el proyecto y preparar el entorno

```bash
git clone --branch develop https://github.com/DEstupinan/Akinoailu.git
cd Akinoailu
cp .env.example .env
```

En PowerShell, el último comando puede ejecutarse como `Copy-Item .env.example .env`.

Edita `.env` y configura estas variables:

```dotenv
POSTGRES_USER=akinoailu_app
POSTGRES_PASSWORD=akinoailu_local_password
POSTGRES_DB=akinoailu_db
```

**Importante:** actualmente `backend/db.pl` utiliza el DSN `akinoailu_dsn` y solicita el usuario `akinoailu_app` y la contraseña `akinoailu_local_password` directamente en el código. La contraseña de ejemplo de `.env.example` es distinta; debe ajustarse para que coincida. Las variables `DB_*` del ejemplo no configuran por sí solas la conexión ODBC del backend.

### 2. Configurar el DSN ODBC

Crea un DSN de sistema llamado `akinoailu_dsn` con estos parámetros:

| Parámetro | Valor |
| --- | --- |
| Controlador | PostgreSQL Unicode (o el nombre del controlador psqlODBC instalado) |
| Servidor | `127.0.0.1` |
| Puerto | `5433` |
| Base de datos | `akinoailu_db` |

En Windows, créalo desde el Administrador de orígenes de datos ODBC de la misma arquitectura que SWI-Prolog. En Linux/WSL, instala unixODBC y psqlODBC y registra el DSN en `/etc/odbc.ini` o `~/.odbc.ini`. El valor de `Driver` debe coincidir con el nombre registrado en el sistema.

Ejemplo de configuración para Linux/WSL:

```ini
[akinoailu_dsn]
Driver=PostgreSQL Unicode
Servername=127.0.0.1
Port=5433
Database=akinoailu_db
```

### 3. Iniciar PostgreSQL

Desde la raíz del proyecto:

```bash
docker compose up -d db
```

Comprueba que el contenedor esté listo:

```bash
docker compose ps
docker compose logs db
```

Los scripts de `db/init/` crean el esquema y cargan el catálogo inicial. Docker ejecuta esos scripts **solo cuando el volumen de PostgreSQL se crea por primera vez**. Si ya existe un volumen, `docker compose up` no vuelve a ejecutar la inicialización.

Para reconstruir la base desde cero se puede ejecutar `docker compose down -v` y después iniciar el servicio otra vez. **Este comando elimina el volumen y todos los datos almacenados en él.**

### 4. Iniciar el backend Prolog

En una terminal, desde la raíz del proyecto:

```bash
cd backend
swipl -s motor.pl -g main
```

El servidor HTTP queda disponible en:

```
http://localhost:8000
```

El backend se ejecuta en el equipo anfitrión y conecta con PostgreSQL a través del DSN ODBC configurado anteriormente.

### 5. Iniciar el frontend

En otra terminal:

```bash
cd frontend
npm ci
npm run dev
```

Vite inicia el frontend normalmente en [http://localhost:5173](http://localhost:5173). Las peticiones a `/api` se redirigen mediante el proxy de Vite al backend en `http://127.0.0.1:8000`.

## API del juego

El backend expone el endpoint:

```http
POST /api/siguiente
Content-Type: application/json
```

El cuerpo contiene la lista completa de respuestas registradas durante la partida. Cada elemento identifica la clave interna del atributo y el valor contestado:

```json
{
  "respuestas": [
    { "clave": "es_persona_real", "valor": "no" },
    { "clave": "es_de_anime", "valor": "si" }
  ]
}
```

Para comenzar una partida se envía una lista vacía: `{"respuestas":[]}`.

La respuesta indica la acción decidida por el motor. Los tipos actuales son:

- `preguntar`: incluye la clave del atributo y el texto de la pregunta.
- `adivinar`: incluye el identificador y el nombre del personaje.
- `sin_preguntas`: no queda una pregunta disponible que divida a los candidatos.
- `sin_candidatos`: las respuestas no dejan personajes compatibles.

## Comandos útiles

Desde `frontend/`:

```bash
npm run build
npm run lint
```

Para detener los servicios, ejecuta desde la raíz:

```bash
docker compose down
```

Este comando detiene y elimina el contenedor, pero conserva el volumen de PostgreSQL.

## Estado del proyecto

El flujo principal de preguntas y adivinanza está implementado. La incorporación de personajes, el aprendizaje de nuevos atributos tras una adivinanza fallida y las mejoras adicionales de estrategia están previstos para etapas posteriores.


### Modelo abierto de conocimiento

Las relaciones pueden ser positivas (`TRUE`), negativas (`FALSE`) o desconocidas (sin fila). El motor descarta candidatos únicamente cuando una respuesta contradice un valor conocido; los desconocidos pueden permanecer en ambas ramas de una pregunta. Así, la ausencia de datos no se convierte en una respuesta negativa.
