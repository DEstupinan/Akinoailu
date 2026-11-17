% ==========================================
% MOTOR DE INFERENCIA (Lógica Pura)
% ==========================================

% Un candidato es un personaje que tiene TODOS los atributos confirmados.
candidato(P) :-
    personaje(P, Atributos),
    findall(A, confirmado(A), Confirmados),
    subconjunto(Confirmados, Atributos).

% Verifica si todos los elementos de la lista 1 están en la lista 2.
subconjunto([], _).
subconjunto([X|Resto], Lista) :-
    member(X, Lista),
    subconjunto(Resto, Lista).

% Regla: Para saber si un atributo ya fue preguntado
preguntado(Atributo) :- confirmado(Atributo);descartado(Atributo).


% ==========================================
% ESTRATEGIA DE SELECCIÓN DE PREGUNTAS
% ==========================================


%Cuantos Candidatos tienen el atributo X
conteo_atributo(X, Candidatos, N) :-
    findall(P, (member(P, Candidatos), personaje(P, Atributos), member(X, Atributos)), Lista),
    length(Lista, N).

%que tan alejado esta un atributo de la mitad
distancia(Atributo, Candidatos, Dist) :-
    length(Candidatos, Total),
    conteo_atributo(Atributo, Candidatos, N),
    N > 0,
    N < Total,
    Dist is abs(N/Total - 0.5).


mejor_pregunta(Estado, MejorAtributo) :-
    candidatos(Estado, Candidatos),
    length(Candidatos, Total),
    Total > 1,
    atributos_elegibles(Estado, Candidatos, Atributos),
    findall(Dist-A,
            ( member(A, Atributos),
              distancia(A, Candidatos, Dist) ),
            Pares),
    Pares \== [],
    keysort(Pares, [_-MejorAtributo|_]).



mejor_pregunta(Atributo) :-
        !preguntado(Atributo),
        mejor_puntaje(Atributo).


mejor_puntaje(Atributo) :-
    findall(X,personaje(_,X), P),
    findall(Atributo, member(Atributo,P), Bag),

    length(Bag,N),
    length(P,N2),

    N is N2/2.
    
    
