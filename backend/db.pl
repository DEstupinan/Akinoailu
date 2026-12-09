%% db.pl - Acceso a PostgreSQL y conversión entre filas SQL y términos Prolog.
%% Modelo abierto: TRUE = SÍ, FALSE = NO y ausencia = DESCONOCIDO.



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

%% cte_candidatos(-SQL): conserva candidatos salvo contradicción explícita.
%% Una respuesta SÍ solo descarta un FALSE conocido; una respuesta NO solo
%% descarta un TRUE conocido. La ausencia de relación permanece desconocida.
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
        '    JOIN entidad_atributo ea',
        '      ON ea.atributo_id = a.id',
        '     AND ea.entidad_id = e.id',
        '    WHERE a.dominio_id = e.dominio_id',
        '      AND (',
        '        (a.nombre = ANY(?::text[]) AND ea.valor IS FALSE)',
        '        OR',
        '        (a.nombre = ANY(?::text[]) AND ea.valor IS TRUE)',
        '      )',
        '  )',
        ')'
    ], ' ', SQL).

%% sql_estadisticas(-SQL): cuenta cuántos candidatos sobrevivirían a cada respuesta.
%% Los desconocidos pueden sobrevivir tanto a SÍ como a NO; por eso las dos
%% ramas pueden solaparse y sus tamaños ya no tienen que sumar exactamente Total.
sql_estadisticas(SQL) :-
    cte_candidatos(CTE),
    atomic_list_concat([
        CTE,

        ', total AS (',
        '   SELECT COUNT(*) AS n',
        '   FROM candidatos',
        '), valores AS (',
        '   SELECT ea.atributo_id,',
        '          COUNT(*) FILTER (WHERE ea.valor IS TRUE) AS n_si_conocido,',
        '          COUNT(*) FILTER (WHERE ea.valor IS FALSE) AS n_no_conocido',
        '   FROM candidatos c',
        '   JOIN entidad_atributo ea ON ea.entidad_id = c.id',
        '   GROUP BY ea.atributo_id',
        '), disponibilidad AS (',
        '   SELECT a.nombre, a.pregunta, t.n,',
        '          COALESCE(v.n_si_conocido, 0) AS n_si_conocido,',
        '          COALESCE(v.n_no_conocido, 0) AS n_no_conocido,',
        '          t.n - COALESCE(v.n_si_conocido, 0)',
        '              - COALESCE(v.n_no_conocido, 0) AS n_desconocido',
        '   FROM dom d',
        '   JOIN atributos a ON a.dominio_id = d.id',
        '   CROSS JOIN total t',
        '   LEFT JOIN valores v ON v.atributo_id = a.id',
        '), cuentas AS (',
        '   SELECT nombre, pregunta,',
        '          n_si_conocido + n_desconocido AS n_si,',
        '          n_no_conocido + n_desconocido AS n_no',
        '   FROM disponibilidad',
        '   WHERE n_si_conocido + n_desconocido > 0',
        '     AND n_no_conocido + n_desconocido > 0',
        '     AND (n_si_conocido + n_desconocido < n',
        '          OR n_no_conocido + n_desconocido < n)',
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
