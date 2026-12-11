
:- module(preguntas, [
    mejor_pregunta/4
]).

:- use_module(library(lists)).

%% mejor_pregunta(+Respuestas, +Total, +Cuentas, -Mejor): cuenta del atributo no
%% respondido que mejor divide los candidatos, con menor peor grupo resultante;
%% falla si no queda ninguna pregunta que divida.

mejor_pregunta(Respuestas, Total, Cuentas, Mejor) :-
    findall(
        PeorCaso-cuenta(Id, Pregunta, Si),
        (
            member(cuenta(Id, Pregunta, Si), Cuentas),
            \+ respondido(Id, Respuestas),
            Si > 0,
            Si < Total,
            PeorCaso is max(Si, Total - Si)
        ),
        Opciones
    ),
    msort(Opciones, [_-Mejor|_]).

%% respondido(+Id, +Respuestas): el atributo ya fue preguntado.

respondido(Id, Respuestas) :- member(si(Id), Respuestas).
respondido(Id, Respuestas) :- member(no(Id), Respuestas).
