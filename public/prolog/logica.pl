%% ============================================================
%% CAPA DE LÓGICA PURA
%% Motor de inferencia. No sabe de dónde salen los datos:
%% solo usa personaje/2 (definido en datos.pl).
%% ============================================================

%% cumple(+Atributos, +Estado)
cumple(Atributos, Estado) :-
    forall(member(si(A), Estado), member(A, Atributos)),
    forall(member(no(A), Estado), \+ member(A, Atributos)).

%% candidato(+Personaje, +Estado)
candidato(P, Estado) :-
    personaje(P, Atributos),
    cumple(Atributos, Estado).

%% candidatos(+Estado, -Lista)
candidatos(Estado, Lista) :-
    findall(P, candidato(P, Estado), Lista).

%% preguntado(+Estado, +Atributo)
preguntado(Estado, A) :- member(si(A), Estado).
preguntado(Estado, A) :- member(no(A), Estado).

%% excluir_preguntados(+Estado, +Atributos, -Restantes)
excluir_preguntados(_, [], []).
excluir_preguntados(Estado, [A|Resto], Resultado) :-
    (   preguntado(Estado, A)
    ->  Resultado = RestoResultado
    ;   Resultado = [A|RestoResultado]
    ),
    excluir_preguntados(Estado, Resto, RestoResultado).

%% atributos_elegibles(+Estado, +Candidatos, -Atributos)
atributos_elegibles(Estado, Candidatos, Atributos) :-
    findall(A, (member(P, Candidatos), personaje(P, Lista), member(A, Lista)), Todos),
    sort(Todos, Unicos),
    excluir_preguntados(Estado, Unicos, Atributos).