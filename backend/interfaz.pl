%% ============================================================
%% CAPA PÚBLICA / ORQUESTADOR
%% Coordina un turno: pide números a la BD y decide con la estrategia.
%% ============================================================

:- module(interfaz, [siguiente_accion/2]).

:- use_module(estrategia).
:- use_module(db).

%% siguiente_accion(+Respuestas, -Accion)
%  Respuestas = [si(A), no(B), ...]
%  Accion = adivinar(Id, Nombre) | preguntar(Atributo)
%         | sin_candidatos | sin_preguntas
siguiente_accion(Respuestas, Accion) :-
    % 1. La BD cuenta: cuántos candidatos quedan y, por atributo,
    %    cuántos lo tienen (Si) y a cuántos consta que no (No).
    estadisticas_candidatos(Respuestas, Total, Cuentas),
    % 2. Con esos números se decide el turno.
    decidir_accion(Total, Cuentas, Respuestas, Accion).

%% decidir_accion(+Total, +Cuentas, +Respuestas, -Accion)
%  DECISIÓN: if-then-else en lugar de varias cláusulas, para que los
%  casos sean mutuamente excluyentes y no queden puntos de elección.
decidir_accion(Total, Cuentas, Respuestas, Accion) :-
    (   Total =:= 0
    ->  Accion = sin_candidatos            % respuestas contradictorias
    ;   Total =:= 1
    ->  obtener_unico_candidato(Respuestas, Id, Nombre),
        Accion = adivinar(Id, Nombre)      % solo queda uno
    ;   mejor_pregunta(Total, Cuentas, Respuestas, Atributo)
    ->  Accion = preguntar(Atributo)       % hay una pregunta útil
    ;   Accion = sin_preguntas             % varios candidatos indistinguibles
    ).
