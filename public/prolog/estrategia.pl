%% ============================================================
%% CAPA DE ESTRATEGIA
%% Selección declarativa de la mejor siguiente pregunta.
%% ============================================================

%% mejor_pregunta(+Candidatos,+Respuestas,-MejorAtributo)
%  Elige el atributo no preguntado que mejor reparte los candidatos.
mejor_pregunta(Candidatos, Respuestas, MejorAtributo) :-
    findall(Distancia-Atributo,
        pregunta_posible(Candidatos, Respuestas, Atributo, Distancia),
        Opciones),
    Opciones \== [],
    keysort(Opciones, [_-MejorAtributo|_]).

%% pregunta_posible(+Candidatos,+Respuestas,-Atributo,-Distancia)
%  Genera solo atributos útiles y todavía no preguntados.
pregunta_posible(Candidatos, Respuestas, Atributo, Distancia) :-
    atributos_unicos(Candidatos, Atributos),
    member(Atributo, Atributos),
    \+ atributo_preguntado(Atributo, Respuestas),
    distancia_equilibrada(Atributo, Candidatos, Distancia).

%% distancia_equilibrada(+Atributo,+Candidatos,-Distancia)
%  Distancia respecto a una división ideal 50/50.
%  Se excluyen atributos presentes en todos o en ninguno.
distancia_equilibrada(Atributo, Candidatos, Distancia) :-
    length(Candidatos, Total),
    contar_con_atributo(Atributo, Candidatos, ConAtributo),
    ConAtributo > 0,
    ConAtributo < Total,
    Distancia is abs((ConAtributo / Total) - 0.5).

%% atributos_unicos(+Candidatos,-Atributos)
%  Devuelve una lista ordenada y sin duplicados.
atributos_unicos(Candidatos, Atributos) :-
    setof(Atributo,
        Personaje^AtributosPersonaje^(
            member(Personaje, Candidatos),
            personaje(Personaje, AtributosPersonaje),
            member(Atributo, AtributosPersonaje)
        ),
        Atributos).

%% contar_con_atributo(+Atributo,+Candidatos,-Cantidad)
contar_con_atributo(Atributo, Candidatos, Cantidad) :-
    include(personaje_tiene_atributo(Atributo), Candidatos, Coincidentes),
    length(Coincidentes, Cantidad).

%% personaje_tiene_atributo(+Atributo,+Personaje)
personaje_tiene_atributo(Atributo, Personaje) :-
    personaje(Personaje, Atributos),
    member(Atributo, Atributos).