%% ============================================================
%% CAPA ESTRATEGIA
%% Decide QUÉ preguntar a partir de números, sin tocar la BD.
%% ============================================================
%% Idea: como no sabemos qué responderá el usuario, elegimos la
%% pregunta que deja MENOS candidatos en el PEOR caso.
%%
%% Con tres estados (sí / no / desconocido), cada respuesta elimina
%% solo a quien la contradice con evidencia explícita:
%%   - responde "sí" -> se eliminan los No      -> quedan Total - No
%%   - responde "no" -> se eliminan los Si      -> quedan Total - Si
%% Los desconocidos sobreviven siempre.
%%
%% Peor caso = max(Total - No, Total - Si) = Total - min(Si, No)
%% Se prefiere el menor peor caso (equivale a maximizar min(Si, No)).
%% Sin desconocidos, esto coincide con acercarse a 50/50.
%% ============================================================

:- module(estrategia, [mejor_pregunta/4]).
:- use_module(library(lists)).

%% mejor_pregunta(+Total, +Cuentas, +Respuestas, -MejorAtributo)
%  Total      : número de candidatos vivos.
%  Cuentas    : lista de cuenta(Atributo, Si, No), que entrega db.pl.
%               Desconocidos = Total - Si - No (no hace falta pasarlos).
%  Respuestas : [si(A), no(B), ...] ya dadas en la partida.
%  Falla si ninguna pregunta es útil (el orquestador lo maneja).
mejor_pregunta(Total, Cuentas, Respuestas, MejorAtributo) :-
	findall(PeorCaso - Atributo,
		(member(cuenta(Atributo, Si, No),
				Cuentas),
			% DECISIÓN: exigir Si > 0 y No > 0. Si uno es cero, hay una
			% respuesta posible que no descarta a nadie: pregunta insegura.
			Si > 0,
			No > 0,
			atributo_sin_preguntar(Atributo, Respuestas),
			% Candidatos que quedan en el peor caso (menor es mejor).
			PeorCaso is Total - min(Si, No)),
		Opciones),
	Opciones \== [],
	% DECISIÓN: msort/2 compara el par completo: primero PeorCaso y, si
	% empatan, el nombre del atributo (alfabético). Resultado determinista.
	% keysort/2 dejaría el orden de los empates a merced del GROUP BY.
	msort(Opciones, [_ - MejorAtributo|_]).

%% atributo_sin_preguntar(+Atributo, +Respuestas)
%  Triunfa si el atributo no ha sido respondido ni con 'sí' ni con 'no'.
%  NOTA: hoy es una salvaguarda redundante, porque tras responder un
%  atributo su Si o su No queda en 0 y el filtro de arriba ya lo excluye.
%  Será necesaria cuando exista la respuesta "no sé", que no filtra.
atributo_sin_preguntar(Atributo, Respuestas) :-
	 \+ member(si(Atributo),
		Respuestas),
	 \+ member(no(Atributo),
		Respuestas).
