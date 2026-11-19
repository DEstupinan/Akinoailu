%% ============================================================
%% CAPA DE ESTADO
%% Única responsabilidad: gestionar las respuestas del usuario.
%% ============================================================

:- dynamic(confirmado/1).
:- dynamic(descartado/1).

%% iniciar_partida
%  Limpia el estado para una nueva partida.
iniciar_partida :-
    retractall(confirmado(_)),
    retractall(descartado(_)).

%% responder_si(+Atributo)
responder_si(A) :- assertz(confirmado(A)).

%% responder_no(+Atributo)
responder_no(A) :- assertz(descartado(A)).

%% preguntado(+Atributo)
%  Verdadero si el atributo ya se preguntó (con sí o con no).
preguntado(A) :- confirmado(A).
preguntado(A) :- descartado(A).