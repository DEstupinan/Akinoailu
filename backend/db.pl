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
        [ user('akinoailu_app'),
          password('akinoailu_local_password'),
          open(multiple)
        ]).

ejecutar_consulta(Cx, SQL, Params, Filas) :-
    setup_call_cleanup(
        odbc_prepare(Cx, SQL, [default, default], Stmt),
        findall(Fila, odbc_execute(Stmt, Params, Fila), Filas),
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

sql_total(SQL) :-
    cte_candidatos(CTE),
    atomic_list_concat(
        [CTE, 'SELECT COUNT(*) FROM candidatos'],
        ' ', SQL
    ).

%% ============================================================
%% CUENTAS
%%
%% Para cada atributo de personajes:
%%   Si = candidatos con relación TRUE.
%%   No = Total - Si.
%%
%% Solo devuelve atributos que dividen a los candidatos:
%%   0 < Si < Total.
%%
%% Esto excluye automáticamente atributos ya respondidos:
%% después de un SÍ, Si = Total; después de un NO, Si = 0.
%% ============================================================

sql_cuentas(SQL) :-
    cte_candidatos(CTE),
    atomic_list_concat([
        CTE,
        'SELECT a.nombre,',
        '       COUNT(ea.entidad_id) AS n_si,',
        '       COUNT(*) - COUNT(ea.entidad_id) AS n_no',
        'FROM candidatos c',
        'CROSS JOIN dom d',
        'JOIN atributos a ON a.dominio_id = d.id',
        'LEFT JOIN entidad_atributo ea',
        '  ON ea.entidad_id = c.id',
        ' AND ea.atributo_id = a.id',
        ' AND ea.valor IS TRUE',
        'GROUP BY a.id, a.nombre',
        'HAVING COUNT(ea.entidad_id) > 0',
        '   AND COUNT(ea.entidad_id) < COUNT(*)'
    ], ' ', SQL).

sql_unico(SQL) :-
    cte_candidatos(CTE),
    atomic_list_concat(
        [CTE, 'SELECT id, nombre FROM candidatos LIMIT 1'],
        ' ', SQL
    ).

%% ============================================================
%% API PÚBLICA
%% ============================================================

estadisticas_candidatos(Respuestas, Total, Cuentas) :-
    parametros(Respuestas, Params),
    sql_total(SqlTotal),
    sql_cuentas(SqlCuentas),
    setup_call_cleanup(
        con_conexion_odbc(Cx),
        ( ejecutar_consulta(Cx, SqlTotal, Params, [row(Total)]),
          ejecutar_consulta(Cx, SqlCuentas, Params, Filas),
          maplist(fila_a_cuenta, Filas, Cuentas)
        ),
        odbc_disconnect(Cx)
    ).

fila_a_cuenta(row(Nombre, Si, No), cuenta(Atributo, Si, No)) :-
    atom_string(Atributo, Nombre).

obtener_unico_candidato(Respuestas, Id, Nombre) :-
    parametros(Respuestas, Params),
    sql_unico(Sql),
    setup_call_cleanup(
        con_conexion_odbc(Cx),
        once(ejecutar_consulta(Cx, Sql, Params, [row(Id, Nombre)|_])),
        odbc_disconnect(Cx)
    ).

%% ============================================================
%% PARÁMETROS: arrays PostgreSQL de atributos SÍ y NO.
%% Se escapan comillas y barras invertidas para no romper el array.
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
    maplist(escapar_caracter_array, Caracteres, Partes),
    append(Partes, Escapados),
    atom_chars(Contenido, Escapados),
    format(atom(Elemento), '"~w"', [Contenido]).

escapar_caracter_array('"', ['\\', '"']) :- !.
escapar_caracter_array('\\', ['\\', '\\']) :- !.
escapar_caracter_array(Caracter, [Caracter]).
