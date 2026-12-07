# Seeds de Akinoailu

El dataset completo está dividido por responsabilidad:

- `01_entidades.sql`: dominio y entidades.
- `02_atributos.sql`: catálogo de atributos y preguntas.
- `relaciones/`: relaciones agrupadas por temática.
- `seed_completo.sql`: punto de entrada que ejecuta todos los módulos en orden y dentro de una transacción.

## Carga completa

El esquema se crea automáticamente desde `db/init`. El dataset grande se carga explícitamente para que Docker no inserte miles de registros de forma inesperada al crear un volumen.

El servicio PostgreSQL monta esta carpeta en `/seeds`. Con el contenedor `akinoailu-postgres` en ejecución:

```bash
docker exec akinoailu-postgres psql -U akinoailu_app -d akinoailu_db -v ON_ERROR_STOP=1 -f /seeds/seed_completo.sql
```

Si cambiaste el usuario o el nombre de la base de datos, ajusta `-U` y `-d` según tu archivo de entorno.

También puedes ejecutarlo desde tu máquina con `psql` instalado:

```bash
psql "postgresql://akinoailu_app:TU_PASSWORD@localhost:5433/akinoailu_db" -v ON_ERROR_STOP=1 -f db/seeds/seed_completo.sql
```

## Orden y seguridad

1. El esquema debe existir.
2. Se insertan el dominio y las entidades.
3. Se insertan los atributos.
4. Se cargan las relaciones.
5. Se actualizan las secuencias al máximo ID insertado.

Los IDs no se renumeran. Las inserciones usan `ON CONFLICT DO NOTHING` (y la clave primaria compuesta para relaciones), por lo que se pueden repetir sin duplicar filas existentes. Todo el proceso está dentro de una transacción: si falla un módulo, se revierte la carga completa.

## Conteos del archivo original

- 2.350 entidades.
- 548 atributos.
- 22.395 relaciones.

Los conteos se obtuvieron contando las filas del SQL original. No se ejecutó la carga contra PostgreSQL como parte de esta reorganización.
