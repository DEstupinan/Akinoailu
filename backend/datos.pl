:- module(datos, [
    estadisticas_candidatos/3,
    obtener_unico_candidato/3,
    atributo/1,
    personaje/2,
    tiene/2
]).

:- use_module(library(lists)).

% --- DATOS MOCK ---
personaje(1, messi).
personaje(2, ronaldo).
personaje(3, frida).
personaje(4, einstein).
personaje(5, cleopatra).

atributo(hombre). atributo(mujer). atributo(vivo). atributo(muerto).
atributo(deportista). atributo(pintor). atributo(cientifico). atributo(gobernante).
atributo(futbolista). atributo(argentino). atributo(portugues). atributo(mexicano).
atributo(aleman). atributo(egipcio).

tiene(1, hombre). tiene(1, vivo). tiene(1, deportista). tiene(1, futbolista). tiene(1, argentino).
tiene(2, hombre). tiene(2, vivo). tiene(2, deportista). tiene(2, futbolista). tiene(2, portugues).
tiene(3, mujer). tiene(3, muerto). tiene(3, pintor). tiene(3, mexicano).
tiene(4, hombre). tiene(4, muerto). tiene(4, cientifico). tiene(4, aleman).
tiene(5, mujer). tiene(5, muerto). tiene(5, gobernante). tiene(5, egipcio).

% --- SIMULACIÓN DE CONSULTAS SQL ---
% En db.pl esto será un SELECT COUNT(*) y un GROUP BY
estadisticas_candidatos(Respuestas, Total, Conteos) :-
    findall(Id, (personaje(Id, _), cumple(Id, Respuestas)), Candidatos),
    length(Candidatos, Total),
    findall(A, (member(Id, Candidatos), tiene(Id, A)), TodosAtributos),
    msort(TodosAtributos, Ordenados),
    clumped(Ordenados, Conteos).

obtener_unico_candidato(Respuestas, Id, Nombre) :-
    findall(I, (personaje(I, _), cumple(I, Respuestas)), [Id]),
    personaje(Id, Nombre).

cumple(Id, []).
cumple(Id, [si(A)|R]) :- tiene(Id, A), cumple(Id, R).
cumple(Id, [no(A)|R]) :- \+ tiene(Id, A), cumple(Id, R).