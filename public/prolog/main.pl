%% ============================================================
%% PUNTO DE ENTRADA
%% Carga los módulos y expone la interfaz para React.
%% ============================================================

%% siguiente_accion(+Estado, -Accion)
%%   adivinar(P) | preguntar(A) | sin_candidatos | sin_preguntas
siguiente_accion(Estado, Accion) :-
    candidatos(Estado, Candidatos),
    length(Candidatos, Total),
    (   Total =:= 0
    ->  Accion = sin_candidatos
    ;   Total =:= 1
    ->  Candidatos = [P],
        Accion = adivinar(P)
    ;   mejor_pregunta(Estado, A)
    ->  Accion = preguntar(A)
    ;   Accion = sin_preguntas
    ).

%% responder_si(+Estado, -NuevoEstado)
responder_si(Estado, [si(A)|Estado]) :- mejor_pregunta(Estado, A).

%% responder_no(+Estado, -NuevoEstado)
responder_no(Estado, [no(A)|Estado]) :- mejor_pregunta(Estado, A).