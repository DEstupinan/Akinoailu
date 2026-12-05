
%% ============================================================
%% CAPA DE DATOS - db.pl
%% Modelo cerrado: ausencia de relación = NO.
%% ============================================================

:- module(db, [
    estadisticas_candidatos/3,
    obtener_unico_candidato/3
]).

:- use_module(library(lists)).
:- use_module(library(odbc)).

%% ============================================================
%% CONEXIÓN
%% ============================================================

con_conexion_odbc(Cx) :-
    odbc_connect('akinoailu_dsn', Cx,
        [
            user('akinoailu_app'),
            password('akinoailu_local_password'),
            open(multiple)
        ]).

ejecutar_consulta(Cx, SQL, Params, Filas) :-
    setup_call_cleanup(
        odbc_prepare(Cx, SQL, [default, default], Stmt),
        findall(
            Fila,
            odbc_execute(Stmt, Params, Fila),
            Filas
        ),
        odbc_free_statement(Stmt)
    ).

%% ============================================================
%% CANDIDATOS
%%
%% Parámetros:
%%   1. Atributos respondidos SÍ.
%%   2. Atributos respondidos NO.
%%
%% Modelo cerrado:
%%   SÍ -> debe existir una relación TRUE.
%%   NO -> no debe existir una relación TRUE.
%% ============================================================

cte_candidatos(SQL) :-
    atomic_list_concat([
        'WITH dom AS (',
        '  SELECT id FROM dominios WHERE nombre = ''personajes''',
        '), candidatos AS (',
        '  SELECT e.id, e.nombre',
        '  FROM entidades e',
        '  JOIN dom d ON d.id = e.dominio_id',
        '  WHERE NOT EXISTS (',
        '    SELECT 1',
        '    FROM atributos a',
        '    WHERE a.dominio_id = e.dominio_id',
        '      AND a.nombre = ANY(?::text[])',
        '      AND NOT EXISTS (',
        '        SELECT 1',
        '        FROM entidad_atributo ea',
        '        WHERE ea.entidad_id = e.id',
        '          AND ea.atributo_id = a.id',
        '          AND ea.valor IS TRUE',
        '      )',
        '  )',
        '  AND NOT EXISTS (',
        '    SELECT 1',
        '    FROM atributos a',
        '    JOIN entidad_atributo ea',
        '      ON ea.atributo_id = a.id',
        '     AND ea.entidad_id = e.id',
        '    WHERE a.dominio_id = e.dominio_id',
        '      AND a.nombre = ANY(?::text[])',
        '      AND ea.valor IS TRUE',
        '  )',
        ')'
    ], ' ', SQL).

%% ============================================================
%% ESTADÍSTICAS COMBINADAS
%%
%% Calcula en una sola consulta:
%%   - Total de candidatos.
%%   - Cantidad de candidatos con cada atributo (SÍ).
%%   - Cantidad de candidatos sin cada atributo (NO).
%%
%% Solo devuelve atributos que dividen a los candidatos:
%%   0 < Si < Total.
%%
%% La CTE candidatos se reutiliza para el total y los positivos.
%% ============================================================

sql_estadisticas(SQL) :-
    cte_candidatos(CTE),
    atomic_list_concat([
        CTE,

        ', total AS (',
        '   SELECT COUNT(*) AS n',
        '   FROM candidatos',
        '), positivos AS (',
        '   SELECT ea.atributo_id, COUNT(*) AS n_si',
        '   FROM candidatos c',
        '   JOIN entidad_atributo ea',
        '     ON ea.entidad_id = c.id',
        '    AND ea.valor IS TRUE',
        '   GROUP BY ea.atributo_id',
        '), cuentas AS (',
        '   SELECT a.nombre,',
        '          COALESCE(p.n_si, 0) AS n_si,',
        '          t.n - COALESCE(p.n_si, 0) AS n_no',
        '   FROM dom d',
        '   JOIN atributos a ON a.dominio_id = d.id',
        '   CROSS JOIN total t',
        '   LEFT JOIN positivos p ON p.atributo_id = a.id',
        '   WHERE COALESCE(p.n_si, 0) > 0',
        '     AND COALESCE(p.n_si, 0) < t.n',
        ')',

        'SELECT t.n,',
        '       (c.nombre IS NULL)::int,',
        '       c.nombre,',
        '       COALESCE(c.n_si, 0),',
        '       COALESCE(c.n_no, 0)',
        'FROM total t',
        'LEFT JOIN cuentas c ON TRUE'

    ], ' ', SQL).

%% ============================================================
%% CONSULTA DE CANDIDATO ÚNICO
%% ============================================================

sql_unico(SQL) :-
    cte_candidatos(CTE),
    atomic_list_concat(
        [
            CTE,
            'SELECT id, nombre FROM candidatos LIMIT 1'
        ],
        ' ',
        SQL
    ).

%% ============================================================
%% API PÚBLICA
%% ============================================================

estadisticas_candidatos(Respuestas, Total, Cuentas) :-
    parametros(Respuestas, Params),
    sql_estadisticas(SQL),

    setup_call_cleanup(
        con_conexion_odbc(Cx),

        (
            ejecutar_consulta(
                Cx,
                SQL,
                Params,
                Filas
            ),

            filas_a_estadisticas(
                Filas,
                Total,
                Cuentas
            )
        ),

        odbc_disconnect(Cx)
    ).

%% ============================================================
%% CONVERSIÓN DE RESULTADOS
%% ============================================================

filas_a_estadisticas(
    [row(Total, _, _, _, _)|Filas],
    Total,
    Cuentas
) :-
    findall(
        row(Nombre, Si, No),
        member(row(_, 0, Nombre, Si, No), Filas),
        FilasCuentas
    ),
    maplist(fila_a_cuenta, FilasCuentas, Cuentas).

fila_a_cuenta(
    row(Nombre, Si, No),
    cuenta(Atributo, Si, No)
) :-
    atom_string(Atributo, Nombre).

%% ============================================================
%% OBTENER CANDIDATO ÚNICO
%% ============================================================

obtener_unico_candidato(Respuestas, Id, Nombre) :-
    parametros(Respuestas, Params),
    sql_unico(SQL),

    setup_call_cleanup(
        con_conexion_odbc(Cx),

        (
            ejecutar_consulta(
                Cx,
                SQL,
                Params,
                Filas
            ),
            Filas = [row(Id, Nombre)|_]
        ),

        odbc_disconnect(Cx)
    ).

%% ============================================================
%% PARÁMETROS: ARRAYS POSTGRESQL DE ATRIBUTOS SÍ Y NO
%%
%% Se escapan comillas y barras invertidas para no romper
%% la representación del array de PostgreSQL.
%% ============================================================

parametros(Respuestas, [SiArr, NoArr]) :-
    findall(A, member(si(A), Respuestas), Si),
    findall(A, member(no(A), Respuestas), No),
    lista_pg(Si, SiArr),
    lista_pg(No, NoArr).

lista_pg(Atributos, Arr) :-
    maplist(elemento_pg, Atributos, Elementos),
    atomic_list_concat(Elementos, ',', Interior),
    format(atom(Arr), '{~w}', [Interior]).

elemento_pg(Atributo, Elemento) :-
    atom_chars(Atributo, Caracteres),
    maplist(
        escapar_caracter_array,
        Caracteres,
        Partes
    ),
    append(Partes, Escapados),
    atom_chars(Contenido, Escapados),
    format(atom(Elemento), '"~w"', [Contenido]).

escapar_caracter_array('"', ['\\', '"']) :- !.
escapar_caracter_array('\\', ['\\', '\\']) :- !.
escapar_caracter_array(Caracter, [Caracter]).
