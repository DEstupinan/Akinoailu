%% ============================================================
%% CAPA DE DATOS - db.pl
%% ============================================================

:- module(db, [
    estadisticas_candidatos/3,
    obtener_unico_candidato/3
]).

:- use_module(library(apply)).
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
        odbc_prepare(Cx, SQL, [default, default],Stmt),
        findall(Fila, odbc_execute(Stmt, Params, Fila), Filas),
        odbc_free_statement(Stmt)).

%% ============================================================
%% SQL (dominio 'personajes' hardcodeado)
%% ============================================================

cte_candidatos(Sql) :-
    atomic_list_concat([
        'WITH candidatos AS (',
        '  SELECT e.id, e.nombre',
        '  FROM entidades e',
        '  JOIN dominios d ON d.id = e.dominio_id',
        '  WHERE d.nombre = ''personajes''',          % <-- hardcodeado
        '    AND NOT EXISTS (',
        '      SELECT 1 FROM entidad_atributo ea',
        '      JOIN atributos a ON a.id = ea.atributo_id',
        '      WHERE ea.entidad_id = e.id',
        '        AND a.dominio_id = e.dominio_id',
        '        AND NOT ea.valor',
        '        AND a.nombre = ANY(?::text[]))',
        '    AND NOT EXISTS (',
        '      SELECT 1 FROM entidad_atributo ea',
        '      JOIN atributos a ON a.id = ea.atributo_id',
        '      WHERE ea.entidad_id = e.id',
        '        AND a.dominio_id = e.dominio_id',
        '        AND ea.valor',
        '        AND a.nombre = ANY(?::text[]))',
        ')'
    ], ' ', Sql).

sql_total(Sql) :-
    cte_candidatos(C),
    atomic_list_concat([C, 'SELECT count(*) FROM candidatos'], ' ', Sql).

sql_cuentas(Sql) :-
    cte_candidatos(C),
    atomic_list_concat([
        C,
        'SELECT a.nombre,',
        '       count(*) FILTER (WHERE ea.valor)     AS n_si,',
        '       count(*) FILTER (WHERE NOT ea.valor) AS n_no',
        'FROM candidatos c',
        'JOIN entidad_atributo ea ON ea.entidad_id = c.id',
        'JOIN atributos a ON a.id = ea.atributo_id',
        'GROUP BY a.nombre'
    ], ' ', Sql).

sql_unico(Sql) :-
    cte_candidatos(C),
    atomic_list_concat([C, 'SELECT id, nombre FROM candidatos LIMIT 1'], ' ', Sql).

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
          maplist(fila_a_cuenta, Filas, Cuentas) ),
        odbc_disconnect(Cx)).

fila_a_cuenta(row(Nombre, Si, No), cuenta(Atributo, Si, No)) :-
    atom_string(Atributo, Nombre).

obtener_unico_candidato(Respuestas, Id, Nombre) :-
    parametros(Respuestas, Params),
    sql_unico(Sql),
    setup_call_cleanup(
        con_conexion_odbc(Cx),
        once(ejecutar_consulta(Cx, Sql, Params, [row(Id, Nombre)|_])),
        odbc_disconnect(Cx)).

%% ============================================================
%% PARÁMETROS (solo 2 arrays: sí y no)
%% ============================================================

parametros(Respuestas, [SiArr, NoArr]) :-
    findall(A, member(si(A), Respuestas), Si),
    findall(A, member(no(A), Respuestas), No),
    lista_pg(Si, SiArr),
    lista_pg(No, NoArr).

lista_pg(Atributos, Arr) :-
    atomic_list_concat(Atributos, ',', Interior),
    format(atom(Arr), '{~w}', [Interior]).