:- module(estrategia, [mejor_pregunta/4]).
:- use_module(estado).
:- use_module(library(lists)).

%% mejor_pregunta(+Total, +Conteos, +Respuestas, -MejorAtributo)
mejor_pregunta(Total, Conteos, Respuestas, MejorAtributo) :-
    findall(Distancia-Atributo,
        ( member(Atributo-N, Conteos),
          N > 0,                      
          N < Total,                  
          \+ estado:atributo_preguntado(Atributo, Respuestas),
          Distancia is abs(2 * N - Total) ), % Distancia perfecta en enteros
        Opciones),
    Opciones \== [],
    keysort(Opciones, [_-MejorAtributo|_]).