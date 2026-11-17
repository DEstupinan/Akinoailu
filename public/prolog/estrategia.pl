%% ============================================================
%% CAPA DE ESTRATEGIA
%% Selección de la mejor pregunta. Solo depende de logica.pl
%% y de personaje/2 (vía logica).
%% ============================================================

%% conteo_atributo(+Atributo, +Candidatos, -N)
conteo_atributo(Atributo, Candidatos, N) :-
    findall(P, (member(P, Candidatos), personaje(P, Atributos), member(Atributo, Atributos)), Lista),
    length(Lista, N).

%% distancia(+Atributo, +Candidatos, -Dist)
distancia(Atributo, Candidatos, Dist) :-
    length(Candidatos, Total),
    conteo_atributo(Atributo, Candidatos, N),
    N > 0,
    N < Total,
    Dist is abs(N/Total - 0.5).

%% pregunta_posible(+Estado, -Atributo, -Dist)
pregunta_posible(Estado, Atributo, Dist) :-
    candidatos(Estado, Candidatos),
    length(Candidatos, Total),
    Total > 1,
    atributos_elegibles(Estado, Candidatos, Atributos),
    member(Atributo, Atributos),
    distancia(Atributo, Candidatos, Dist).

%% mejor_pregunta(+Estado, -MejorAtributo)
mejor_pregunta(Estado, MejorAtributo) :-
    findall(Dist-Atributo, pregunta_posible(Estado, Atributo, Dist), Pares),
    Pares \== [],
    keysort(Pares, [_-MejorAtributo|_]).