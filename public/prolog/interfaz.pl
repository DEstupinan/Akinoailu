%% ============================================================
%% CAPA DE INTERFAZ
%% Única responsabilidad: decidir qué acción toca en cada turno.
%% React solo conoce este archivo.
%% ============================================================

%% siguiente_accion(-Accion)
%  Accion = adivinar(P) | preguntar(A) | sin_candidatos | sin_preguntas
siguiente_accion(Accion) :-
	candidatos(Candidatos,Total),
	(Total =:= 0 ->
	Accion = sin_candidatos;
	Total =:= 1 ->
	Candidatos = [P],
		Accion = adivinar(P);
	mejor_pregunta(Candidatos,Total, A) ->
	Accion = preguntar(A);
	Accion = sin_preguntas).