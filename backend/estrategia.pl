%% ============================================================
%% CAPA ESTRATEGIA
%% ============================================================
:- module(estrategia, [mejor_pregunta/4]).
:- use_module(library(lists)).

%% mejor_pregunta(+Total, +Conteos, +Respuestas, -MejorAtributo)
mejor_pregunta(Total, Conteos, Respuestas, MejorAtributo) :-
    findall(Distancia-Atributo,
        ( member(Atributo-N, Conteos),
          N > 0,                                  
          N < Total,                              
          atributo_sin_preguntar(Atributo, Respuestas),
          Distancia is abs(2 * N - Total) ),      
        Opciones),
    Opciones \== [],
    msort(Opciones, [_-MejorAtributo|_]).          

atributo_sin_preguntar(Atributo, Respuestas) :-
    \+ member(si(Atributo), Respuestas),
    \+ member(no(Atributo), Respuestas).