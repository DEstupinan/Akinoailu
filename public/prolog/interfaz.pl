%% ============================================================
%% CAPA PÚBLICA DE LA PARTIDA
%% Orquesta una acción por turno sin mantener estado en hechos.
%% Esta es la interfaz que deberá utilizar React, una API o pruebas.
%% ============================================================

%% nueva_partida(-Respuestas)
%  Devuelve el estado inicial de una partida.
nueva_partida(Respuestas) :-
    iniciar_partida(Respuestas).

%% siguiente_accion(+Respuestas,-Accion)
%  Accion puede ser:
%    adivinar(Personaje)
%    preguntar(Atributo)
%    sin_candidatos
%    sin_preguntas
siguiente_accion(Respuestas, Accion) :-
    personajes_candidatos(Respuestas, Candidatos),
    length(Candidatos, Cantidad),
    decidir_accion(Candidatos, Cantidad, Respuestas, Accion).

%% decidir_accion(+Candidatos,+Cantidad,+Respuestas,-Accion)
decidir_accion([], 0, _, sin_candidatos).
decidir_accion([Personaje], 1, _, adivinar(Personaje)).
decidir_accion(Candidatos, Cantidad, Respuestas, Accion) :-
    Cantidad > 1,
    ( mejor_pregunta(Candidatos, Respuestas, Atributo) ->
        Accion = preguntar(Atributo)
    ;
        Accion = sin_preguntas
    ).

%% registrar_respuesta(+Respuesta,+RespuestasActuales,-NuevasRespuestas)
%  Valida y aplica una respuesta sin modificar el conocimiento global.
registrar_respuesta(Respuesta, RespuestasActuales, NuevasRespuestas) :-
    aplicar_respuesta(Respuesta, RespuestasActuales, NuevasRespuestas).

%% aprender_personaje(+Nombre,+Respuestas)
%  Aprende un personaje nuevo a partir de las respuestas afirmativas
%  acumuladas durante la partida.
aprender_personaje(Nombre, Respuestas) :-
    registrar_personaje_desde_respuestas(Nombre, Respuestas).