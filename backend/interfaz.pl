%% ============================================================
%% CAPA PÚBLICA / ORQUESTADOR 
%% ============================================================

:- module(interfaz, [
    siguiente_accion/2
]).

:- use_module(logica).
:- use_module(estrategia).
:- use_module(db).

%% siguiente_accion(+Respuestas, -Accion)
%  Accion = adivinar(Id, Nombre) | preguntar(Atributo) | sin_candidatos | sin_preguntas
siguiente_accion(Respuestas, Accion) :-
    % 1. Pedimos las estadísticas a la BD (¿cuántos quedan? ¿cómo se dividen?)
    db:estadisticas_candidatos(Respuestas, Total, Conteos),
    
    % 2. Decidimos el turno con esos números
    decidir_accion(Total, Conteos, Respuestas, Accion).

decidir_accion(0, _, _, sin_candidatos).
decidir_accion(1, _, Respuestas, adivinar(Id, Nombre)) :-
    db:obtener_unico_candidato(Respuestas, Id, Nombre).
decidir_accion(Total, Conteos, Respuestas, Accion) :-
    Total > 1,
    (   estrategia:mejor_pregunta(Total, Conteos, Respuestas, Atributo)
    ->  Accion = preguntar(Atributo)
    ;   Accion = sin_preguntas
    ).