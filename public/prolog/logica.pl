%% ============================================================
%% CAPA DE LÓGICA
%% Motor de deducción. Recibe el estado de una partida como
%% argumento y no modifica hechos ni mantiene estado global.
%% ============================================================

%% personajes_candidatos(+Respuestas,-Lista)
%  Lista contiene los personajes compatibles con todas las respuestas.
personajes_candidatos(Respuestas, Lista) :-
    findall(Personaje,
        ( personaje(Personaje, Atributos),
          cumple_respuestas(Atributos, Respuestas)
        ),
        Lista).

%% cumple_respuestas(+Atributos,+Respuestas)
%  La relación triunfa si los atributos satisfacen cada respuesta.
cumple_respuestas(_, []).
cumple_respuestas(Atributos, [si(Atributo)|Restantes]) :-
    member(Atributo, Atributos),
    cumple_respuestas(Atributos, Restantes).
cumple_respuestas(Atributos, [no(Atributo)|Restantes]) :-
    \+ member(Atributo, Atributos),
    cumple_respuestas(Atributos, Restantes).