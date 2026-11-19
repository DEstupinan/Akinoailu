%% ============================================================
%% CAPA DE ACCESO A DATOS
%% Única responsabilidad: exponer personaje/2.
%% Si mañana hay BD, se sustituye este archivo por datos_sql.pl
%% manteniendo la misma firma personaje/2.
%% ============================================================

:- dynamic(personaje/2).

%% personaje(+Nombre, -Atributos)
personaje('Einstein', [cientifico, hombre, aleman, bigote, premio_nobel]).
personaje('Cleopatra', [gobernante, mujer, egipcia, antigua, famosa]).
personaje('Messi', [deportista, hombre, argentino, contemporaneo, futbolista]).
personaje('Shakira', [artista, mujer, colombiana, contemporaneo, cantante]).
personaje('Michael Jackson', [artista, hombre, estadounidense, contemporaneo, cantante, bailarin]).
personaje('Frida Kahlo', [artista, mujer, mexicana, contemporaneo, pintora]).
personaje('Cristobal Colon', [explorador, hombre, italiano, antiguo, navegante]).
personaje('Marie Curie', [cientifico, mujer, polaca, premio_nobel, fisica]).
personaje('Steve Jobs', [empresario, hombre, estadounidense, contemporaneo, tecnologia]).
personaje('Fidel Castro', [gobernante, hombre, cubano, contemporaneo, politico]).

%% aprender_personaje(+Nombre, +Atributos)
aprender_personaje(Nombre, Atributos) :-
    ( personaje(Nombre, _)
    -> true
    ;  assertz(personaje(Nombre, Atributos))
    ).