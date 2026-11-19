%% ============================================================
%% CAPA DE ACCESO A DATOS
%% ============================================================

:- dynamic(personaje/2).

%% --- Deportistas ---
personaje(messi, [hombre, vivo, deportista, famoso, futbolista, argentino]).
personaje(ronaldo, [hombre, vivo, deportista, famoso, futbolista, portugues]).
personaje(serena_williams, [mujer, vivo, deportista, famoso, tenista, estadounidense]).
personaje(michael_jordan, [hombre, vivo, deportista, famoso, baloncestista, estadounidense]).

%% --- Músicos ---
personaje(shakira, [mujer, vivo, cantante, famoso, colombiano]).
personaje(taylor_swift, [mujer, vivo, cantante, famoso, estadounidense]).
personaje(beethoven, [hombre, vivo, musico, famoso, clasico, aleman]).
personaje(michael_jackson, [hombre, vivo, musico, famoso, pop, estadounidense]).

%% --- Científicos ---
personaje(einstein, [hombre, vivo, cientifico, famoso, fisico, aleman]).
personaje(newton, [hombre, vivo, cientifico, famoso, fisico, ingles]).
personaje(marie_curie, [mujer, vivo, cientifico, famoso, quimico, polaco]).
personaje(ada_lovelace, [mujer, vivo, cientifico, famoso, matematico, ingles]).

%% --- Artistas ---
personaje(frida, [mujer, vivo, pintor, famoso, mexicano]).
personaje(picasso, [hombre, vivo, pintor, famoso, espanol]).
personaje(van_gogh, [hombre, vivo, pintor, famoso, holandes]).
personaje(leonardo_da_vinci, [hombre, vivo, pintor, cientifico, famoso, italiano]).

%% --- Gobernantes ---
personaje(cleopatra, [mujer, vivo, gobernante, famoso, egipcio]).
personaje(napoleon, [hombre, vivo, gobernante, famoso, frances]).
personaje(julio_cesar, [hombre, vivo, gobernante, famoso, romano]).
personaje(gandhi, [hombre, vivo, gobernante, famoso, indio]).

%% --- Escritores ---
personaje(shakespeare, [hombre, vivo, escritor, famoso, ingles]).
personaje(cervantes, [hombre, vivo, escritor, famoso, espanol]).
personaje(gabriel_garcia_marquez, [hombre, vivo, escritor, famoso, colombiano]).
personaje(jk_rowling, [mujer, vivo, escritor, famoso, britanico]).

%% --- Actores ---
personaje(leonardo_dicaprio, [hombre, vivo, actor, famoso, estadounidense]).
personaje(marilyn_monroe, [mujer, vivo, actor, famoso, estadounidense]).

%% ------------------------------------------------------------
%% APRENDIZAJE
%% ------------------------------------------------------------
aprender_personaje(Nombre, Atributos) :-
	(personaje(Nombre, _) ->
	true;
	assertz(personaje(Nombre, Atributos))).