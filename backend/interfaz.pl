%% ============================================================
%% CAPA PÚBLICA / ORQUESTADOR
%% ============================================================
:- module(interfaz, [siguiente_accion/2]).

:- use_module(estrategia).
:- use_module(db).

%% Accion = adivinar(Id,Nombre) | preguntar(Atributo)
%%        | sin_candidatos | sin_preguntas
siguiente_accion(Respuestas, Accion) :-
	db : estadisticas_candidatos(Respuestas, Total, Conteos),
	decidir_accion(Total, Conteos, Respuestas, Accion).

decidir_accion(Total, Conteos, Respuestas, Accion) :-
	(Total =:= 0 ->
	Accion = sin_candidatos;
	Total =:= 1 ->
	db : obtener_unico_candidato(Respuestas, Id, Nombre),
		Accion = adivinar(Id, Nombre);
	estrategia : mejor_pregunta(Total, Conteos, Respuestas, Atributo) ->
	Accion = preguntar(Atributo);
	Accion = sin_preguntas).