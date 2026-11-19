%% ============================================================
%% CAPA DE ESTRATEGIA
%% Selección de la mejor pregunta.
%% ============================================================

%% mejor_pregunta_de(+Candidatos,+Total, -MejorAtributo)
%  Elige la pregunta posible de menor distancia.
mejor_pregunta(Candidatos,Total, MejorAtributo) :-
	Total > 1,
	findall(Dist - A,
		pregunta_posible(Candidatos, Total, A, Dist),
		Pares),
	Pares \== [],
	keysort(Pares, [_ - MejorAtributo|_]).

%% pregunta_posible(+Candidatos, +Total, -Atributo, -Dist)
%  Describe todas las preguntas válidas con su distancia.
pregunta_posible(Candidatos, Total, Atributo, Dist) :-
	atributos_de(Candidatos, Atributos),
	member(Atributo, Atributos),
	 \+ preguntado(Atributo),
	distancia(Atributo, Candidatos, Total, Dist).

%% distancia(+Atributo, +Candidatos, +Total, -Dist)
%  Dist = |N/Total - 0.5|. Falla si N = 0 o N = Total.
distancia(Atributo, Candidatos, Total, Dist) :-
	contar_con_atributo(Atributo, Candidatos, N),
	N > 0,
	N < Total,
	Dist is abs(N/Total - 0.5).

%% atributos_de(+Candidatos, -Atributos)
%  Atributos únicos presentes en los candidatos.
atributos_de(Candidatos, Atributos) :-
	setof(A,
		P^(member(P, Candidatos),
			personaje(P, As),
			member(A, As)),
		Atributos).

%% contar_con_atributo(+Atributo, +Candidatos, -N)
%  N = cuántos candidatos tienen el atributo.
contar_con_atributo(Atributo, Candidatos, N) :-
	 include(tiene_atributo(Atributo),
		Candidatos,
		Con),
	length(Con, N).

%% tiene_atributo(+Atributo, +Personaje)
tiene_atributo(Atributo, P) :-
	personaje(P, Atributos),
	member(Atributo, Atributos).