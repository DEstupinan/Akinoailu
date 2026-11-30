:- module(estado, [
    iniciar_partida/1,
    aplicar_respuesta/3,
    atributo_preguntado/2,
    respuesta_confirmada/2,
    respuesta_descartada/2
]).

:- use_module(datos). % (Mañana será db.pl)

iniciar_partida([]).

aplicar_respuesta(Respuesta, Actuales, [Respuesta|Actuales]) :-
    ( Respuesta = si(A) ; Respuesta = no(A) ),
    atom(A),
    datos:atributo(A),
    \+ atributo_preguntado(A, Actuales).

atributo_preguntado(A, Respuestas) :-
    ( respuesta_confirmada(A, Respuestas)
    ; respuesta_descartada(A, Respuestas) ).

respuesta_confirmada(A, Respuestas) :- memberchk(si(A), Respuestas).
respuesta_descartada(A, Respuestas) :- memberchk(no(A), Respuestas).