# Inicialización de PostgreSQL

Los scripts de esta carpeta se ejecutan en orden alfabético sobre una base vacía. No reordenes ni ejecutes módulos aislados: varios dependen de los anteriores.

## Secuencia

1. `001_esquema.sql`: estructura, claves e índices.
2. `002_entidades.sql` y `003_atributos.sql`: catálogo base.
3. `004`–`007`: relaciones afirmativas por temática.
4. `008_finalizar_catalogo.sql` y `009_enriquecimiento_catalogo.sql`: normalización y enriquecimiento.
5. `010`–`012`: negativas y clasificaciones generales, temporales y geográficas.
6. `013_revision_catalogo_atributos.sql`: normalización y consolidación de atributos.
7. `014_relaciones_negativas_prioridad_51_100.sql`: negativas curadas de la siguiente tanda.
8. `015_apariencia_humanoide_y_cobertura_abierta.sql`: separa especie y apariencia; amplía la cobertura.
9. `016_negativas_personas_reales.sql` y `017_negativas_personas_humanas.sql`: negativas dinámicas verificadas.

## Modelo abierto

- `TRUE`: se conoce que posee el atributo.
- `FALSE`: se conoce que no lo posee.
- Sin fila: desconocido. Nunca equivale a `FALSE`.

Las cargas usan conflictos controlados y validaciones; una contradicción conocida debe detener la transacción y revisarse, no sobrescribirse silenciosamente.

## Bases existentes

Para actualizar una base existente, ejecuta en orden los diez scripts de `db/migrations/` desde la raíz del repositorio. Haz antes una copia de seguridad y usa `ON_ERROR_STOP=1`. No vuelvas a ejecutar los scripts de inicialización sobre un volumen existente ni borres el volumen para aplicar migraciones.

## Auditoría

`db/auditorias/002_cobertura_perfiles_modelo_abierto.sql` contiene consultas de solo lectura para medir cobertura y localizar perfiles incompletos.
