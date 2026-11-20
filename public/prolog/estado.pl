%% ============================================================
%% CAPA DE ESTADO
%% Única responsabilidad: representar y validar las respuestas
%% de una partida sin hechos globales ni estado compartido.
%% ============================================================

%% iniciar_partida(-Respuestas)
%  Crea el estado inicial de una partida.
iniciar_partida([]).

%% aplicar_respuesta(+Respuesta,+RespuestasActuales,-NuevasRespuestas)
%  Respuesta es una estructura si(Atributo) o no(Atributo).
%  La nueva respuesta se añade al principio de la lista.
aplicar_respuesta(si(Atributo), RespuestasActuales, [si(Atributo)|RespuestasActuales]) :-
    atributo_valido(Atributo),
    no_esta_resuelta(Atributo, RespuestasActuales).

aplicar_respuesta(no(Atributo), RespuestasActuales, [no(Atributo)|RespuestasActuales]) :-
    atributo_valido(Atributo),
    no_esta_resuelta(Atributo, RespuestasActuales).

%% atributo_valido(+Atributo)
%  Solo admite atributos conocidos por el sistema.
atributo_valido(Atributo) :-
    personaje(_, Atributos),
    member(Atributo, Atributos),
    !.

%% no_esta_resuelta(+Atributo,+Respuestas)
%  Impide respuestas contradictorias o repetidas para el mismo atributo.
no_esta_resuelta(Atributo, Respuestas) :-
    \+ member(si(Atributo), Respuestas),
    \+ member(no(Atributo), Respuestas).

%% respuesta_confirmada(+Atributo,+Respuestas)
%  Verdadero si el usuario confirmó el atributo.
respuesta_confirmada(Atributo, Respuestas) :-
    member(si(Atributo), Respuestas).

%% respuesta_descartada(+Atributo,+Respuestas)
%  Verdadero si el usuario descartó el atributo.
respuesta_descartada(Atributo, Respuestas) :-
    member(no(Atributo), Respuestas).

%% atributo_preguntado(+Atributo,+Respuestas)
%  Verdadero si el atributo ya recibió una respuesta sí o no.
atributo_preguntado(Atributo, Respuestas) :-
    respuesta_confirmada(Atributo, Respuestas).
atributo_preguntado(Atributo, Respuestas) :-
    respuesta_descartada(Atributo, Respuestas).