%% ============================================================
%% CAPA DE ACCESO A DATOS
%% Única responsabilidad: aportar personajes y sus atributos.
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
personaje(beethoven, [hombre, muerto, musico, famoso, clasico, aleman]).
personaje(michael_jackson, [hombre, muerto, musico, famoso, pop, estadounidense]).

%% --- Científicos ---
personaje(einstein, [hombre, muerto, cientifico, famoso, fisico, aleman]).
personaje(newton, [hombre, muerto, cientifico, famoso, fisico, ingles]).
personaje(marie_curie, [mujer, muerto, cientifico, famoso, quimico, polaco]).
personaje(ada_lovelace, [mujer, muerto, cientifico, famoso, matematico, ingles]).

%% --- Artistas ---
personaje(frida, [mujer, muerto, pintor, famoso, mexicano]).
personaje(picasso, [hombre, muerto, pintor, famoso, espanol]).
personaje(van_gogh, [hombre, muerto, pintor, famoso, holandes]).
personaje(leonardo_da_vinci, [hombre, muerto, pintor, cientifico, famoso, italiano]).

%% --- Gobernantes ---
personaje(cleopatra, [mujer, muerto, gobernante, famoso, egipcio]).
personaje(napoleon, [hombre, muerto, gobernante, famoso, frances]).
personaje(julio_cesar, [hombre, muerto, gobernante, famoso, romano]).
personaje(gandhi, [hombre, muerto, gobernante, famoso, indio]).

%% --- Escritores ---
personaje(shakespeare, [hombre, muerto, escritor, famoso, ingles]).
personaje(cervantes, [hombre, muerto, escritor, famoso, espanol]).
personaje(gabriel_garcia_marquez, [hombre, muerto, escritor, famoso, colombiano]).
personaje(jk_rowling, [mujer, vivo, escritor, famoso, britanico]).

%% --- Actores ---
personaje(leonardo_dicaprio, [hombre, vivo, actor, famoso, estadounidense]).
personaje(marilyn_monroe, [mujer, muerto, actor, famoso, estadounidense]).

%% ------------------------------------------------------------
%% CONSULTAS Y APRENDIZAJE
%% ------------------------------------------------------------

%% personaje_conocido(+Personaje)
personaje_conocido(Personaje) :-
    personaje(Personaje, _).

%% registrar_personaje(+Nombre,+Atributos)
%  Añade un personaje nuevo y normaliza sus atributos.
%  Esta mutación queda aislada en la capa de datos.
registrar_personaje(Nombre, Atributos) :-
    atom(Nombre),
    is_list(Atributos),
    Atributos \== [],
    atributos_coherentes(Atributos),
    sort(Atributos, AtributosOrdenados),
    \+ personaje(Nombre, _),
    assertz(personaje(Nombre, AtributosOrdenados)).

%% enriquecer_personaje(+Nombre,+Atributos)
%  Amplía el conocimiento de un personaje existente sin duplicar hechos.
enriquecer_personaje(Nombre, Atributos) :-
    personaje(Nombre, AtributosActuales),
    is_list(Atributos),
    append(AtributosActuales, Atributos, Combinados),
    sort(Combinados, AtributosOrdenados),
    atributos_coherentes(AtributosOrdenados),
    retract(personaje(Nombre, AtributosActuales)),
    assertz(personaje(Nombre, AtributosOrdenados)).

%% registrar_personaje_desde_respuestas(+Nombre,+Respuestas)
%  Convierte las respuestas afirmativas de una partida en atributos
%  iniciales del personaje que el usuario desea enseñar al sistema.
registrar_personaje_desde_respuestas(Nombre, Respuestas) :-
    findall(Atributo,
        member(si(Atributo), Respuestas),
        Atributos),
    registrar_personaje(Nombre, Atributos).

%% atributos_coherentes(+Atributos)
%  Evita combinaciones que representan estados opuestos.
atributos_coherentes(Atributos) :-
    ( member(hombre, Atributos) -> \+ member(mujer, Atributos) ; true ),
    ( member(vivo, Atributos) -> \+ member(muerto, Atributos) ; true ).