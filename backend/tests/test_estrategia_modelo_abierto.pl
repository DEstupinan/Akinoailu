:- begin_tests(estrategia_modelo_abierto).

:- use_module('../estrategia').

test(no_pregunta_cuando_todos_son_desconocidos, [fail]) :-
    mejor_pregunta(4,
        [cuenta(atributo_desconocido, 'Pregunta desconocida', 4, 4)],
        [], _).

test(no_repite_pregunta_respondida_si, [fail]) :-
    mejor_pregunta(4,
        [cuenta(atributo_parcial, 'Pregunta parcial', 4, 3)],
        [si(atributo_parcial)], _).

test(no_repite_pregunta_respondida_no, [fail]) :-
    mejor_pregunta(4,
        [cuenta(atributo_parcial, 'Pregunta parcial', 3, 4)],
        [no(atributo_parcial)], _).

test(acepta_ramas_solapadas_por_desconocidos) :-
    mejor_pregunta(4,
        [cuenta(atributo_parcial, 'Pregunta parcial', 4, 3)],
        [], Mejor),
    assertion(Mejor == atributo_parcial).

test(minimax_prefiere_el_mejor_peor_caso) :-
    mejor_pregunta(4,
        [
            cuenta(pregunta_asimetrica, 'Pregunta asimétrica', 4, 1),
            cuenta(pregunta_equilibrada, 'Pregunta equilibrada', 3, 3)
        ],
        [], Mejor),
    assertion(Mejor == pregunta_equilibrada).

:- end_tests(estrategia_modelo_abierto).
