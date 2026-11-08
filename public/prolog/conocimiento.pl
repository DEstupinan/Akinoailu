:- use_module(library(lists)).
% ==========================================
% BASE DE CONOCIMIENTO DE AKINO AILU
% Hechos: personaje(Nombre, ListaDeAtributos).
% ==========================================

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
personaje('Pelé', [deportista, hombre, brasileno, contemporaneo, futbolista]).
personaje('Aristoteles', [filosofo, hombre, griego, antiguo, escritor]).

% ==========================================
% LISTA MAESTRA DE ATRIBUTOS
% (Para que el motor sepa qué puede preguntar)
% ==========================================
atributo(cientifico).
atributo(hombre).
atributo(aleman).
atributo(bigote).
atributo(premio_nobel).
atributo(gobernante).
atributo(mujer).
atributo(egipcia).
atributo(antigua).
atributo(famosa).
atributo(deportista).
atributo(argentino).
atributo(contemporaneo).
atributo(futbolista).
atributo(artista).
atributo(colombiana).
atributo(cantante).
atributo(estadounidense).
atributo(bailarin).
atributo(mexicana).
atributo(pintora).
atributo(explorador).
atributo(italiano).
atributo(antiguo).
atributo(navegante).
atributo(polaca).
atributo(fisica).
atributo(empresario).
atributo(tecnologia).
atributo(cubano).
atributo(politico).
atributo(brasileno).
atributo(filosofo).
atributo(griego).
atributo(escritor).

