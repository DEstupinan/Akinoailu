%% ============================================================
%% CAPA PUBLICA / ORQUESTADOR
%% ============================================================
:- module(interfaz, [siguiente_accion/2]).

:- use_module(estrategia).
:- use_module(db).

%% Respuestas = [si(Atributo), no(OtroAtributo), ...]
%% Accion = adivinar(Id, Nombre) | preguntar(Clave, Pregunta)
%%        | sin_candidatos | sin_preguntas
siguiente_accion(Respuestas, Accion) :-
    estadisticas_candidatos(Respuestas, Total, Cuentas),
    decidir_accion(Total, Cuentas, Respuestas, Accion).

decidir_accion(Total, _Cuentas, _Respuestas, sin_candidatos) :-
    Total =:= 0,
    !.
decidir_accion(1, _Cuentas, Respuestas, adivinar(Id, Nombre)) :-
    !,
    obtener_unico_candidato(Respuestas, Id, Nombre).
decidir_accion(Total, Cuentas, Respuestas, Accion) :-
    (   mejor_pregunta(Total, Cuentas, Respuestas, Clave)
    ->  member(cuenta(Clave, Pregunta, _, _), Cuentas),
        Accion = preguntar(Clave, Pregunta)
    ;   Accion = sin_preguntas
    ).
