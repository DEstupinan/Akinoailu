%% interfaz.pl - Orquestador del motor: combina el filtrado de candidatos y la estrategia.

:- module(interfaz, [siguiente_accion/2]).

:- use_module(estrategia).
:- use_module(db).

%% siguiente_accion(+Respuestas, -Accion): calcula estadísticas y determina la acción siguiente.
%% Accion: preguntar(Clave, Pregunta), adivinar(Id, Nombre), sin_candidatos o sin_preguntas.
siguiente_accion(Respuestas, Accion) :-
    estadisticas_candidatos(Respuestas, Total, Cuentas),
    decidir_accion(Total, Cuentas, Respuestas, Accion).

%% decidir_accion(+Total, +Cuentas, +Respuestas, -Accion): resuelve los casos terminales
%% o delega en mejor_pregunta/4 cuando quedan varios candidatos.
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
