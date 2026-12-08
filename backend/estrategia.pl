%% estrategia.pl - Selección declarativa de la siguiente pregunta.


:- module(estrategia, [mejor_pregunta/4]).

:- use_module(library(lists)).

%% mejor_pregunta(+Total, +Cuentas, +Respuestas, -MejorAtributo): elige la clave
%% que minimiza max(Si, No). Respuestas se conserva por compatibilidad.
mejor_pregunta(Total, Cuentas, _Respuestas, MejorAtributo) :-
    integer(Total),
    Total > 1,
    findall(PeorCaso-Atributo,
        ( member(cuenta(Atributo, _Pregunta, Si, No), Cuentas),
          conteos_validos(Total, Si, No),
          Si > 0,
          No > 0,
          PeorCaso is max(Si, No)
        ),
        Opciones),
    Opciones \== [],
    msort(Opciones, [_-MejorAtributo|_]).

%% conteos_validos(+Total, +Si, +No): verifica que ambos grupos formen una partición válida.
conteos_validos(Total, Si, No) :-
    integer(Si),
    integer(No),
    Si >= 0,
    No >= 0,
    Si + No =:= Total.
