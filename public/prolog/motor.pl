%% ============================================================
%% MOTOR AKINOAILU
%% Punto de entrada para cargar las capas del sistema.
%% ============================================================

:- consult('datos.pl').
:- consult('estado.pl').
:- consult('logica.pl').
:- consult('estrategia.pl').
:- consult('textos.pl').
:- consult('interfaz.pl').

%% Predicado público principal de arranque:
%% nueva_partida(Respuestas).
