
:- module(filtrado, [
    candidatos/2,
    unico_candidato/3
]).

:- use_module(library(lists)).
:- use_module(conocimiento, [
    dominio/2,
    entidad/3
]).
:- use_module(inferencia, [
    atributos_verdaderos/2
]).

%% candidatos(+Respuestas, -Candidatos): candidatos compatibles con las respuestas
%% si(Id)/no(Id), cada uno con sus atributos verdaderos; candidato(Id, Nombre, Verdad).

candidatos(Respuestas, Candidatos) :-
    dominio_juego(DomId),
    findall(
        candidato(Id, Nombre, AtributosVerdaderos),
        (
            entidad(Id, DomId, Nombre),
            atributos_verdaderos(Id, AtributosVerdaderos),
            compatible(AtributosVerdaderos, Respuestas)
        ),
        Candidatos
    ).

%% unico_candidato(+Respuestas, -Id, -Nombre): candidato restante; falla si no queda exactamente uno.

unico_candidato(Respuestas, Id, Nombre) :-
    candidatos(Respuestas, [candidato(Id, Nombre, _)]).

%% dominio_juego(-DomId): identificador del dominio de personajes.

dominio_juego(DomId) :-
    dominio(DomId, Nombre),
    downcase_atom(Nombre, personajes).

%% compatible(+AtributosVerdaderos, +Respuestas): comprueba que se cumplan las
%% respuestas sí y no sobre el conjunto de atributos verdaderos.

compatible(AtributosVerdaderos, Respuestas) :-
    forall(
        member(si(Atributo), Respuestas),
        member(Atributo, AtributosVerdaderos)
    ),
    forall(
        member(no(Atributo), Respuestas),
        \+ member(Atributo, AtributosVerdaderos)
    ).
