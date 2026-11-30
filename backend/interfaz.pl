:- module(interfaz, [
    nueva_partida/1,
    siguiente_accion/2,
    registrar_respuesta/3
]).

:- use_module(estado).
:- use_module(estrategia).
:- use_module(datos).

nueva_partida(Respuestas) :- estado:iniciar_partida(Respuestas).

%% siguiente_accion(+Respuestas, -Accion)
siguiente_accion(Respuestas, Accion) :-
    % 1. Pedimos los agregados a la BD (solo números, no personajes)
    datos:estadisticas_candidatos(Respuestas, Total, Conteos),
    % 2. Decidimos el turno
    decidir_accion(Total, Conteos, Respuestas, Accion).

decidir_accion(0, _, _, sin_candidatos).
decidir_accion(1, _, Respuestas, adivinar(Id, Nombre)) :-
    % Si queda 1, pedimos el nombre
    datos:obtener_unico_candidato(Respuestas, Id, Nombre).
decidir_accion(Total, Conteos, Respuestas, Accion) :-
    Total > 1,
    ( estrategia:mejor_pregunta(Total, Conteos, Respuestas, MejorAtributo)
    -> Accion = preguntar(MejorAtributo)
    ;  Accion = sin_preguntas
    ).

registrar_respuesta(Respuesta, Actuales, Nuevas) :-
    estado:aplicar_respuesta(Respuesta, Actuales, Nuevas).