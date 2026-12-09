%% estrategia.pl - Selección declarativa de la siguiente pregunta.


:- module(estrategia, [mejor_pregunta/4]).

:- use_module(library(lists)).

%% mejor_pregunta(+Total, +Cuentas, +Respuestas, -MejorAtributo): minimiza el peor
%% caso. Si/No cuentan candidatos compatibles; un desconocido puede estar en ambas ramas.
%% Nunca se vuelve a preguntar un atributo que ya recibió respuesta.
mejor_pregunta(Total, Cuentas, Respuestas, MejorAtributo) :-
    integer(Total),
    Total > 1,
    findall(PeorCaso-Atributo,
        ( member(cuenta(Atributo, _Pregunta, Si, No), Cuentas),
          \\+ member(si(Atributo), Respuestas),
          \\+ member(no(Atributo), Respuestas),
          conteos_validos(Total, Si, No),
          Si > 0,
          No > 0,
          (Si < Total ; No < Total),
          PeorCaso is max(Si, No)
        ),
        Opciones),
    Opciones \== [],
    msort(Opciones, [_-MejorAtributo|_]).

%% conteos_validos(+Total, +Si, +No): valida ramas posiblemente solapadas por desconocidos.
conteos_validos(Total, Si, No) :-
    integer(Si),
    integer(No),
    Si >= 0,
    No >= 0,
    Si =< Total,
    No =< Total,
    Si + No >= Total.
