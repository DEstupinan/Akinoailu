
:- module(conocimiento, [
    cargar_conocimiento/0,
    dominio/2,
    entidad/3,
    atributo/4,
    relacion/2,
    regla/2
]).

:- use_module(library(odbc)).

:- dynamic dominio/2.
:- dynamic entidad/3.
:- dynamic atributo/4.
:- dynamic relacion/2.
:- dynamic regla/2.

%% cargar_conocimiento/0
%% Carga todas las tablas de PostgreSQL y reemplaza los hechos en memoria.

cargar_conocimiento :-
    setup_call_cleanup(
        conectar(Cx),
        leer_conocimiento(Cx, Datos),
        odbc_disconnect(Cx)
    ),
    convertir_conocimiento(Datos, Hechos),
    instalar_conocimiento(Hechos),
    mostrar_resumen(Hechos).

%% conectar(-Conexion)
%% Utiliza la conexión ODBC local existente del proyecto.

conectar(Cx) :-
    odbc_connect('akinoailu_dsn', Cx, [
        user('akinoailu_app'),
        password('akinoailu_local_password'),
        open(multiple)
    ]).

%% leer_conocimiento(+Conexion, -Datos)
%% Recupera todas las tablas necesarias.

leer_conocimiento(Cx, datos(Dominios, Entidades, Atributos, Relaciones, Reglas)) :-
    ejecutar_consulta(Cx,
        'SELECT id, nombre FROM dominios ORDER BY id',
        Dominios),

    ejecutar_consulta(Cx,
        'SELECT id, dominio_id, nombre FROM entidades ORDER BY id',
        Entidades),

    ejecutar_consulta(Cx,
        'SELECT id, dominio_id, nombre, pregunta FROM atributos ORDER BY id',
        Atributos),

    ejecutar_consulta(Cx,
        'SELECT entidad_id, atributo_id FROM entidad_atributo ORDER BY entidad_id, atributo_id',
        Relaciones),

    ejecutar_consulta(Cx,
        'SELECT atributo_a_id, atributo_b_id FROM reglas_inferencia ORDER BY atributo_a_id, atributo_b_id',
        Reglas).

%% ejecutar_consulta(+Conexion, +SQL, -Filas)
%% Ejecuta una consulta y recupera todas sus filas.

ejecutar_consulta(Cx, SQL, Filas) :-
    setup_call_cleanup(
        odbc_prepare(Cx, SQL, [], Sentencia),
        findall(
            Fila,
            odbc_execute(Sentencia, [], Fila),
            Filas
        ),
        odbc_free_statement(Sentencia)
    ).

%% convertir_conocimiento(+Datos, -Hechos)
%% Transforma las filas ODBC en términos Prolog.

convertir_conocimiento(
    datos(FD, FE, FA, FR, FReg),
    hechos(Dominios, Entidades, Atributos, Relaciones, Reglas)
) :-
    maplist(fila_dominio, FD, Dominios),
    maplist(fila_entidad, FE, Entidades),
    maplist(fila_atributo, FA, Atributos),
    maplist(fila_relacion, FR, Relaciones),
    maplist(fila_regla, FReg, Reglas).

fila_dominio(row(Id, Nombre), dominio(Id, NombreAtom)) :-
    convertir_texto(Nombre, NombreAtom).

fila_entidad(row(Id, DominioId, Nombre), entidad(Id, DominioId, NombreAtom)) :-
    convertir_texto(Nombre, NombreAtom).

fila_atributo(row(Id, DominioId, Nombre, Pregunta),
              atributo(Id, DominioId, NombreAtom, PreguntaAtom)) :-
    convertir_texto(Nombre, NombreAtom),
    convertir_texto(Pregunta, PreguntaAtom).

fila_relacion(row(EntidadId, AtributoId),
              relacion(EntidadId, AtributoId)).

fila_regla(row(Origen, Destino),
           regla(Origen, Destino)).

%% convertir_texto(+Texto, -Atomo)
%% Normaliza los textos devueltos por ODBC.

convertir_texto(Texto, Atomo) :-
    (   atom(Texto)
    ->  Atomo = Texto
    ;   string(Texto)
    ->  atom_string(Atomo, Texto)
    ).

%% instalar_conocimiento(+Hechos)
%% Reemplaza todos los hechos de forma atómica.

instalar_conocimiento(
    hechos(Dominios, Entidades, Atributos, Relaciones, Reglas)
) :-
    transaction((
        retractall(dominio(_, _)),
        retractall(entidad(_, _, _)),
        retractall(atributo(_, _, _, _)),
        retractall(relacion(_, _)),
        retractall(regla(_, _)),

        maplist(assertz, Dominios),
        maplist(assertz, Entidades),
        maplist(assertz, Atributos),
        maplist(assertz, Relaciones),
        maplist(assertz, Reglas)
    )).

%% mostrar_resumen(+Hechos)
%% Informa cuántos elementos se han cargado.

mostrar_resumen(
    hechos(Dominios, Entidades, Atributos, Relaciones, Reglas)
) :-
    length(Dominios, ND),
    length(Entidades, NE),
    length(Atributos, NA),
    length(Relaciones, NR),
    length(Reglas, NReg),

    format('Conocimiento cargado correctamente:~n'),
    format('  Dominios: ~d~n', [ND]),
    format('  Entidades: ~d~n', [NE]),
    format('  Atributos: ~d~n', [NA]),
    format('  Relaciones: ~d~n', [NR]),
    format('  Reglas: ~d~n', [NReg]).
