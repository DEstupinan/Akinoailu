%% db.pl - Acceso a PostgreSQL y conversión entre filas SQL y términos Prolog.
%% Modelo actual: la ausencia de una relación entidad_atributo se interpreta como NO.



:- module(db, [
    estadisticas_candidatos/3,
    obtener_unico_candidato/3
]).

:- use_module(library(lists)).
:- use_module(library(odbc)).

%% con_conexion_odbc(-Conexion): abre la conexión ODBC configurada para Akinoailu.
con_conexion_odbc(Cx) :-
    odbc_connect('akinoailu_dsn', Cx,
        [
            user('akinoailu_app'),
            password('akinoailu_local_password'),
            open(multiple)
        ]).

%% ejecutar_consulta(+Conexion, +SQL, +Parametros, -Filas): ejecuta una consulta preparada y recoge sus filas.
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

%% cte_candidatos(-SQL): genera la consulta base que filtra entidades según respuestas SÍ y NO.
cte_candidatos(SQL) :-
    atomic_list_concat([
        'WITH dom AS (',
        '  SELECT id FROM dominios WHERE lower(nombre) = ''personajes''',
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
        '  )',
        ')'
    ], ' ', SQL).

%% sql_estadisticas(-SQL): genera la consulta que cuenta candidatos y divisiones posibles por atributo.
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
        '   GROUP BY ea.atributo_id',
        '), cuentas AS (',
        '   SELECT a.nombre, a.pregunta,',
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
        '       c.pregunta,',
        '       COALESCE(c.n_si, 0),',
        '       COALESCE(c.n_no, 0)',
        'FROM total t',
        'LEFT JOIN cuentas c ON TRUE'

    ], ' ', SQL).

%% sql_unico(-SQL): genera la consulta para recuperar el candidato restante.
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

%% estadisticas_candidatos(+Respuestas, -Total, -Cuentas): devuelve el total y una lista de cuenta(Clave, Pregunta, Si, No).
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

%% filas_a_estadisticas(+Filas, -Total, -Cuentas): transforma el resultado ODBC en estadísticas del motor.
filas_a_estadisticas(
    [row(Total, _, _, _, _, _)|Filas],
    Total,
    Cuentas
) :-
    findall(
        row(Nombre, Pregunta, Si, No),
        member(row(_, 0, Nombre, Pregunta, Si, No), Filas),
        FilasCuentas
    ),
    maplist(fila_a_cuenta, FilasCuentas, Cuentas).

%% fila_a_cuenta(+Fila, -Cuenta): convierte una fila SQL en cuenta(Clave, Pregunta, Si, No).
fila_a_cuenta(
    row(Nombre, Pregunta, Si, No),
    cuenta(Atributo, Pregunta, Si, No)
) :-
    atom_string(Atributo, Nombre).

%% obtener_unico_candidato(+Respuestas, -Id, -Nombre): recupera el personaje si queda un único candidato.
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

%% parametros(+Respuestas, -Parametros): separa atributos SÍ/NO y los prepara como arrays PostgreSQL.
parametros(Respuestas, [SiArr, NoArr]) :-
    findall(A, member(si(A), Respuestas), Si),
    findall(A, member(no(A), Respuestas), No),
    lista_pg(Si, SiArr),
    lista_pg(No, NoArr).

%% lista_pg(+Atributos, -Array): serializa una lista de átomos como array de PostgreSQL.
lista_pg(Atributos, Arr) :-
    maplist(elemento_pg, Atributos, Elementos),
    atomic_list_concat(Elementos, ',', Interior),
    format(atom(Arr), '{~w}', [Interior]).

%% elemento_pg(+Atributo, -Elemento): escapa y entrecomilla un elemento del array.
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

%% escapar_caracter_array(+Caracter, -Partes): escapa comillas y barras invertidas para arrays PostgreSQL.
escapar_caracter_array('"', ['\\', '"']) :- !.
escapar_caracter_array('\\', ['\\', '\\']) :- !.
escapar_caracter_array(Caracter, [Caracter]).
