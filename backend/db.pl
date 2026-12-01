%% ============================================================
%% CAPA DE ACCESO A DATOS (PostgreSQL)
%% Única responsabilidad: traducir el estado lógico de Prolog
%% a consultas SQL optimizadas.
%% ============================================================

:- module(db, [
    estadisticas_candidatos/3,
    obtener_unico_candidato/3,
    obtener_total_candidatos/2,
    obtener_texto_atributo/2,
    atributo_existe/1
]).

:- use_module(library(odbc)).
:- use_module(library(lists)).

%% Configuración de la conexión (usando el DSN que creaste en Windows)
dsn('akinoailu_dsn').

%% ------------------------------------------------------------
%% CONEXIÓN SEGURA
%% ------------------------------------------------------------
%% with_connection(:Goal)
%  Abre una conexión, ejecuta el Goal y SIEMPRE la cierra al terminar.
with_connection(Goal) :-
    dsn(DSN),
    odbc_connect(DSN, Connection,
                 [ user('akinoailu_app'),
                   password('akinoailu_local_password'),
                   alias(akinoailu_db),
                   open(once)
                 ]),
    call(Goal),
    odbc_disconnect(Connection).

%% ------------------------------------------------------------
%% 1. ESTADÍSTICAS (El núcleo de la eficiencia)
%% ------------------------------------------------------------
%% estadisticas_candidatos(+Respuestas, -Total, -Conteos)
%  Devuelve el número total de candidatos y una lista [Atributo-Cantidad]
%  usando un GROUP BY en PostgreSQL para no sobrecargar a Prolog.
estadisticas_candidatos(Respuestas, Total, Conteos) :-
    construir_where(Respuestas, WhereSql),
    obtener_total_candidatos(WhereSql, Total),
    obtener_conteos(WhereSql, Conteos).

%% construir_where(+Respuestas, -WhereSql)
%  Traduce [si(hombre), no(vivo)] a "EXISTS (...) AND NOT EXISTS (...)"
construir_where([], 'TRUE').
construir_where(Respuestas, WhereSql) :-
    findall(Condicion, (member(R, Respuestas), condicion_sql(R, Condicion)), Condiciones),
    atomic_list_concat(Condiciones, ' AND ', WhereSql).

condicion_sql(si(A), Cond) :-
    format(atom(Cond),
           "EXISTS (SELECT 1 FROM personaje_atributo pa JOIN atributos a ON pa.atributo_id = a.id WHERE pa.personaje_id = p.id AND a.clave = '~w')",
           [A]).
condicion_sql(no(A), Cond) :-
    format(atom(Cond),
           "NOT EXISTS (SELECT 1 FROM personaje_atributo pa JOIN atributos a ON pa.atributo_id = a.id WHERE pa.personaje_id = p.id AND a.clave = '~w')",
           [A]).

%% obtener_total_candidatos(+WhereSql, -Total)
obtener_total_candidatos(WhereSql, Total) :-
    with_connection(
        ( format(atom(Sql), "SELECT COUNT(*) FROM personajes p WHERE ~w", [WhereSql]),
          odbc_query(akinoailu_db, Sql, row(Total)) )
    ).

%% obtener_conteos(+WhereSql, -Conteos)
obtener_conteos(WhereSql, Conteos) :-
    with_connection(
        ( format(atom(Sql),
               "SELECT a.clave, COUNT(pa.personaje_id) \
                FROM atributos a \
                JOIN personaje_atributo pa ON a.id = pa.atributo_id \
                WHERE pa.personaje_id IN (SELECT p.id FROM personajes p WHERE ~w) \
                GROUP BY a.clave",
               [WhereSql]),
          findall(Atributo-Cantidad,
                  odbc_query(akinoailu_db, Sql, row(Atributo, Cantidad)),
                  Conteos) )
    ).

%% ------------------------------------------------------------
%% 2. OBTENER DATOS ESPECÍFICOS
%% ------------------------------------------------------------
%% obtener_unico_candidato(+Respuestas, -Id, -Nombre)
obtener_unico_candidato(Respuestas, Id, Nombre) :-
    construir_where(Respuestas, WhereSql),
    with_connection(
        ( format(atom(Sql),
               "SELECT p.id, p.nombre FROM personajes p WHERE ~w LIMIT 1",
               [WhereSql]),
          odbc_query(akinoailu_db, Sql, row(Id, Nombre)) )
    ).

%% obtener_texto_atributo(+Atributo, -Texto)
%  Trae el texto legible de la BD (ej. 'hombre' -> '¿Es hombre?')
obtener_texto_atributo(Atributo, Texto) :-
    with_connection(
        ( format(atom(Sql), "SELECT texto_pregunta FROM atributos WHERE clave = '~w'", [Atributo]),
          odbc_query(akinoailu_db, Sql, row(Texto)) )
    ).

%% atributo_existe(+Atributo)
%  Para validar el estado sin traer todos los personajes.
atributo_existe(Atributo) :-
    with_connection(
        ( format(atom(Sql), "SELECT 1 FROM atributos WHERE clave = '~w'", [Atributo]),
          odbc_query(akinoailu_db, Sql, _) )
    ).