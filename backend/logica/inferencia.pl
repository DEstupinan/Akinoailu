
:- module(inferencia, [
    atributo_verdadero/2,
    atributos_verdaderos/2
]).

:- use_module(library(lists)).
:- use_module(conocimiento, [
    relacion/2,
    regla/2
]).

%% atributo_verdadero(+Entidad, ?Atributo)
%% Comprueba si un atributo es explícito o puede deducirse.

atributo_verdadero(Entidad, Atributo) :-
    atributos_verdaderos(Entidad, Atributos),
    member(Atributo, Atributos).

%% atributos_verdaderos(+Entidad, -Atributos)
%% Obtiene todos los atributos explícitos e inferidos de una entidad.

atributos_verdaderos(Entidad, Atributos) :-
    findall(
        Atributo,
        (
            relacion(Entidad, Atributo)
            ;
            (
                relacion(Entidad, Origen),
                camino_inferencia(Origen, Atributo, [Origen])
            )
        ),
        AtributosRepetidos
    ),
    sort(AtributosRepetidos, Atributos).

%% camino_inferencia(+Origen, -Destino, +Visitados)
%% Recorre las reglas de implicación de manera transitiva.
%% Visitados evita ciclos en las reglas.

camino_inferencia(Origen, Destino, Visitados) :-
    regla(Origen, Destino),
    \+ memberchk(Destino, Visitados).

camino_inferencia(Origen, Destino, Visitados) :-
    regla(Origen, Intermedio),
    \+ memberchk(Intermedio, Visitados),
    camino_inferencia(
        Intermedio,
        Destino,
        [Intermedio|Visitados]
    ).
