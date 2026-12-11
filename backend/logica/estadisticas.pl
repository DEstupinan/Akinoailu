
:- module(estadisticas, [
    estadisticas/3
]).

:- use_module(library(lists)).
:- use_module(conocimiento, [
    atributo/4
]).
:- use_module(filtrado, [
    candidatos/2
]).

%% estadisticas(+Respuestas, -Total, -Cuentas): total de candidatos y distribución
%% cuenta(Id, Pregunta, Si) de cada atributo verdadero en al menos un candidato;
%% los atributos verdaderos los aporta el filtrado, sin recalcularlos.

estadisticas(Respuestas, Total, Cuentas) :-
    filtrado:candidatos(Respuestas, Candidatos),
    length(Candidatos, Total),
    findall(
        Atributo,
        (
            member(candidato(_, _, AtributosVerdaderos), Candidatos),
            member(Atributo, AtributosVerdaderos)
        ),
        Positivos
    ),
    msort(Positivos, Ordenados),
    agrupar(Ordenados, Conteos),
    maplist(cuenta, Conteos, Cuentas).

%% cuenta(+par(Atributo, Si), -cuenta(Id, Pregunta, Si)): completa la cuenta con la
%% pregunta; las no se derivan como Total - Si donde se necesiten.

cuenta(par(Atributo, Si), cuenta(Atributo, Pregunta, Si)) :-
    atributo(Atributo, _, _, Pregunta).

%% agrupar(+ListaOrdenada, -Conteos): convierte repeticiones consecutivas en pares.

agrupar([], []).
agrupar([Atributo|Xs], [par(Atributo, N)|Resto]) :-
    racha(Atributo, Xs, Ys, M),
    N is M + 1,
    agrupar(Ys, Resto).

%% racha(+Atributo, +Xs, -Ys, -M): consume las repeticiones iniciales del valor.

racha(Atributo, [Atributo|Xs], Ys, M) :- !,
    racha(Atributo, Xs, Ys, K),
    M is K + 1.
racha(_, Ys, Ys, 0).
