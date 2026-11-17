% ==========================================
% ESTADO DINÁMICO Y APRENDIZAJE
% ==========================================

% Declarar predicados dinámicos (necesario para assert/retract)
:- dynamic(confirmado/1).
:- dynamic(descartado/1).
:- dynamic(personaje/2).

% Limpiar el estado para una nueva partida
iniciar_juego :-
    retractall(confirmado(_)),
    retractall(descartado(_)).

% Registrar respuesta del usuario
responder_si(Atributo) :- assert(confirmado(Atributo)).
responder_no(Atributo) :- assert(descartado(Atributo)).

% Aprender un personaje nuevo (si el Akinator falló)
aprender_personaje(Nombre, Atributos) :-
    assert(personaje(Nombre, Atributos)).

% Regla para saber si el juego ya tiene un ganador
juego_terminado(Personaje) :-
    findall(P, candidato(P), Candidatos),
    length(Candidatos, 1),
    Candidatos = [Personaje].