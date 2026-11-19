%% ============================================================
%% CAPA DE LÓGICA PURA
%% Motor de deducción. No sabe cómo se guarda el estado:
%% solo usa confirmado/1, descartado/1 y personaje/2.
%% ============================================================

%% candidatos(-Lista,-Total)
%  Lista de personajes que cumplen las respuestas actuales.
%  Total = número de candidatos actuales.
%  Se materializa solo una vez por turno.
candidatos(Lista, Total) :-
	findall(P,
		adivinar(P),
		Lista),
	length(Lista, Total).

%% adivinar(?Personaje)
%  Genera por backtracking los personajes que cumplen las respuestas.
%  Llama a personaje/2 una sola vez por personaje.
adivinar(P) :-
	personaje(P, Atributos),
	cumple_atributos(Atributos).

%% cumple_atributos(+Atributos)
%  Verdadero si los atributos cumplen todas las respuestas dadas.
cumple_atributos(Atributos) :-
	forall(confirmado(A),
		member(A, Atributos)),
	forall(descartado(A),
		 \+ member(A, Atributos)).