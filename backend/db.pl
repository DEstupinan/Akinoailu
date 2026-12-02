%% ============================================================
%% CAPA DE ACCESO A DATOS (PostgreSQL vía ODBC)
%% ============================================================
%% Única responsabilidad: hacerle preguntas de CONTEO a Postgres.
%% Prolog no carga personajes en memoria: la BD filtra y cuenta, y
%% aquí solo recibimos unos pocos números.
%%
%% Cómo funciona cada turno (idea general):
%%   1. Se abre una conexión a la BD.
%%   2. Se calculan los CANDIDATOS: quienes no contradicen ninguna
%%      respuesta dada. Contradecir significa evidencia EXPLÍCITA:
%%         respondió "sí" a A -> se va quien tiene A = false
%%         respondió "no" a A -> se va quien tiene A = true
%%      (sin fila = desconocido = nunca se elimina)
%%   3. Se cuenta cuántos candidatos hay y, por atributo, cuántos
%%      tienen "sí" y cuántos "no".
%%   4. Se cierra la conexión (siempre, aunque haya un error).
%% ============================================================

:- module(db, [
    estadisticas_candidatos/3,
    obtener_unico_candidato/3
]).

:- use_module(library(odbc)).
:- use_module(library(apply)).

%% ------------------------------------------------------------
%% CONFIGURACIÓN (todo lo que puede cambiar, en un solo sitio)
%% ------------------------------------------------------------
% DECISIÓN: por ahora solo existe la modalidad 'personajes'.
% Cuando haya más, el dominio llegará como parámetro desde el API.
dominio_actual(personajes).

dsn(akinoailu_dsn).
usuario_bd('akinoailu_app').
% OJO: contraseña de desarrollo local. Antes de publicar el repo,
% moverla a una variable de entorno (getenv/2).
clave_bd('akinoailu_local_password').

%% ------------------------------------------------------------
%% 1. ESTADÍSTICAS DEL TURNO
%% ------------------------------------------------------------
%% estadisticas_candidatos(+Respuestas, -Total, -Cuentas)
%  Respuestas = [si(hombre), no(vivo), ...]
%  Total      = cuántos candidatos quedan
%  Cuentas    = [cuenta(Atributo, Si, No), ...]
estadisticas_candidatos(Respuestas, Total, Cuentas) :-
    parametros(Respuestas, Params),
    % DECISIÓN: una conexión por petición, abierta y cerrada con
    % setup_call_cleanup/3, que garantiza el cierre aunque algo falle.
    % Al no usar alias fijo, dos peticiones simultáneas no chocan.
    setup_call_cleanup(
        abrir_conexion(Conn),
        once(calcular(Conn, Params, Total, Cuentas)),
        odbc_disconnect(Conn)).

calcular(Conn, Params, Total, Cuentas) :-
    sql_total(SqlTotal),
    consultar(Conn, SqlTotal, Params, [row(Total)]),
    sql_cuentas(SqlCuentas),
    consultar(Conn, SqlCuentas, Params, Filas),
    maplist(fila_a_cuenta, Filas, Cuentas).

% Convierte una fila de la BD en el término que espera la estrategia.
% atom_string/2 asegura que el atributo sea un ÁTOMO (hombre), no texto.
fila_a_cuenta(row(Nombre, Si, No), cuenta(Atributo, Si, No)) :-
    atom_string(Atributo, Nombre).

%% ------------------------------------------------------------
%% 2. EL ÚNICO CANDIDATO
%% ------------------------------------------------------------
%% obtener_unico_candidato(+Respuestas, -Id, -Nombre)
obtener_unico_candidato(Respuestas, Id, Nombre) :-
    parametros(Respuestas, Params),
    sql_unico(Sql),
    setup_call_cleanup(
        abrir_conexion(Conn),
        once(consultar(Conn, Sql, Params, [row(Id, Nombre)|_])),
        odbc_disconnect(Conn)).

%% ------------------------------------------------------------
%% 3. LAS CONSULTAS SQL
%% ------------------------------------------------------------
% DECISIÓN: las tres consultas son TEXTO FIJO. Los datos variables
% (dominio y respuestas) nunca se pegan dentro del SQL: viajan aparte
% como parámetros (los '?'). Así no hay inyección SQL posible.
% Cada consulta lleva 3 parámetros, en este orden:
%    1) dominio   2) atributos respondidos "sí"   3) atributos respondidos "no"

% Candidatos: entidades del dominio que no contradicen ninguna respuesta.
sql_candidatos(Sql) :-
    atomic_list_concat([
        'WITH candidatos AS (',
        '  SELECT e.id, e.nombre',
        '  FROM entidades e',
        '  JOIN dominios d ON d.id = e.dominio_id',
        '  WHERE d.nombre = ?',
        % Respondió "sí": descartar a quien tiene ese atributo en FALSE.
        '    AND NOT EXISTS (',
        '      SELECT 1 FROM entidad_atributo ea',
        '      JOIN atributos a ON a.id = ea.atributo_id',
        '      WHERE ea.entidad_id = e.id AND a.dominio_id = e.dominio_id',
        '        AND NOT ea.valor AND a.nombre = ANY(?::text[]))',
        % Respondió "no": descartar a quien tiene ese atributo en TRUE.
        '    AND NOT EXISTS (',
        '      SELECT 1 FROM entidad_atributo ea',
        '      JOIN atributos a ON a.id = ea.atributo_id',
        '      WHERE ea.entidad_id = e.id AND a.dominio_id = e.dominio_id',
        '        AND ea.valor AND a.nombre = ANY(?::text[]))',
        ')'
    ], ' ', Sql).

% Cuántos candidatos hay.
sql_total(Sql) :-
    sql_candidatos(Candidatos),
    atomic_list_concat([Candidatos, 'SELECT count(*) FROM candidatos'], ' ', Sql).

% Por atributo: cuántos candidatos lo tienen (sí) y a cuántos consta que no.
sql_cuentas(Sql) :-
    sql_candidatos(Candidatos),
    atomic_list_concat([
        Candidatos,
        'SELECT a.nombre,',
        '       count(*) FILTER (WHERE ea.valor)     AS n_si,',
        '       count(*) FILTER (WHERE NOT ea.valor) AS n_no',
        'FROM candidatos c',
        'JOIN entidad_atributo ea ON ea.entidad_id = c.id',
        'JOIN atributos a ON a.id = ea.atributo_id',
        'GROUP BY a.nombre'
    ], ' ', Sql).

% Un candidato (se usa cuando solo queda uno).
sql_unico(Sql) :-
    sql_candidatos(Candidatos),
    atomic_list_concat([Candidatos, 'SELECT id, nombre FROM candidatos LIMIT 1'], ' ', Sql).

%% ------------------------------------------------------------
%% 4. PIEZAS AUXILIARES
%% ------------------------------------------------------------
% Prepara los 3 parámetros a partir de las respuestas.
parametros(Respuestas, [Dominio, ArraySi, ArrayNo]) :-
    dominio_actual(Dominio),
    findall(A, member(si(A), Respuestas), Sis),
    findall(A, member(no(A), Respuestas), Nos),
    lista_a_array(Sis, ArraySi),
    lista_a_array(Nos, ArrayNo).

% [hombre, vivo] -> '{hombre,vivo}' (el formato de array de Postgres).
% Se validan los nombres: si traen comas, llaves o comillas romperían
% el formato del array. Un nombre inválido es una petición inválida
% (el API la convierte en un error 400).
lista_a_array(Nombres, Array) :-
    (   maplist(nombre_valido, Nombres)
    ->  atomic_list_concat(Nombres, ',', Interior),
        format(atom(Array), '{~w}', [Interior])
    ;   throw(peticion_invalida)
    ).

% Un nombre es válido si son solo letras, dígitos o guion bajo.
nombre_valido(Nombre) :-
    atom(Nombre),
    atom_codes(Nombre, Codigos),
    Codigos \== [],
    forall(member(C, Codigos),
           (   code_type(C, alnum) ; C == 0'_ )).

% Abre una conexión sin alias (cada petición tiene la suya).
abrir_conexion(Conn) :-
    dsn(Dsn),
    usuario_bd(Usuario),
    clave_bd(Clave),
    odbc_connect(Dsn, Conn, [user(Usuario), password(Clave), open(once)]).

% consultar(+Conn, +Sql, +Params, -Filas)
% Ejecuta una consulta con parámetros y devuelve TODAS las filas.
% odbc_free_statement/1 libera la consulta preparada aunque falle.
consultar(Conn, Sql, Params, Filas) :-
    setup_call_cleanup(
        odbc_prepare(Conn, Sql, [default, default, default], Stmt),
        findall(Fila, odbc_execute(Stmt, Params, Fila), Filas),
        odbc_free_statement(Stmt)).
