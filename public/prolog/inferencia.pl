% ==========================================
% MOTOR DE INFERENCIA (Lógica Pura)
% ==========================================

% Regla: Un candidato es un personaje que cumple con TODOS los atributos confirmados
candidato(P) :-
    personaje(P, Atributos),
    cumple_todos(Atributos).

cumple_todos([]).
cumple_todos([Atributo|Resto]) :-
    confirmado(Atributo),
    cumple_todos(Resto).

% Regla: Para saber si un atributo ya fue preguntado
preguntado(Atributo) :- confirmado(Atributo);descartado(Atributo).


% ==========================================
% ESTRATEGIA DE SELECCIÓN DE PREGUNTAS
% ==========================================

siguiente_pregunta(MejorAtributo) :-
    findall(P, candidato(P), Candidatos),
    length(Candidatos, Total),
    Total > 1, 
    findall(Atributo, atributo_posible(Atributo), Atributos),
    eval_attributes(Atributos, Total, MejorAtributo).

atributo_posible(Atributo) :-
    personaje(_, ListaAtributos),
    member(Atributo, ListaAtributos),
    \+ preguntado(Atributo).

eval_attributes([Atributo], _, Atributo) :- !. 

eval_attributes([Atributo|Resto], Total, MejorAtributo) :-
    eval_attributes(Resto, Total, MejorResto),
    puntaje_atributo(Atributo, Total, PuntajeActual),
    puntaje_atributo(MejorResto, Total, PuntajeMejor),
    (   PuntajeActual < PuntajeMejor
    ->  MejorAtributo = Atributo
    ;   MejorAtributo = MejorResto
    ).

puntaje_atributo(Atributo, Total, Puntaje) :-
    findall(P, (candidato(P), personaje(P, A), member(Atributo, A)), ConAtributo),
    length(ConAtributo, Si),
    No is Total - Si,
    Puntaje is abs(Si - No).