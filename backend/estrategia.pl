%% ============================================================
%% CAPA ESTRATEGIA
%% Decide qué preguntar a partir de las cuentas de db.pl.
%% ============================================================
%%
%% En el modelo cerrado, cada candidato tiene SÍ o NO para cada
%% atributo. Por tanto:
%%
%%   Si + No = Total
%%
%% db.pl devuelve únicamente atributos que dividen a los candidatos:
%%
%%   0 < Si < Total
%%
%% Un atributo ya preguntado deja de dividir el conjunto:
%%   - si la respuesta fue SÍ, todos los candidatos tienen el atributo;
%%   - si la respuesta fue NO, ninguno de los candidatos lo tiene.
%%
%% Por eso no hace falta volver a comprobar Respuestas aquí.
%% ============================================================

:- module(estrategia, [mejor_pregunta/4]).

:- use_module(library(lists)).

%% mejor_pregunta(+Total, +Cuentas, +Respuestas, -MejorAtributo)
%%
%% Se conserva el argumento Respuestas por compatibilidad con
%% interfaz.pl, pero la estrategia ya no necesita consultarlo.
%%
%% Cuentas = [cuenta(Atributo, Pregunta, Si, No), ...]
%%
%% Minimax: minimiza el tamaño del grupo más grande.
%% Como el modelo es cerrado, el peor caso es max(Si, No).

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

%% En mundo cerrado los dos grupos deben formar una partición exacta.
conteos_validos(Total, Si, No) :-
    integer(Si),
    integer(No),
    Si >= 0,
    No >= 0,
    Si + No =:= Total.
