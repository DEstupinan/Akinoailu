%% ============================================================
%% MOTOR AKINOAILU - CARGADOR Y ARRANQUE
%% ============================================================
:- use_module(db).
:- use_module(estrategia).
:- use_module(interfaz).
:- use_module(api).

main :-
    iniciar_api(8000),
    format("Akinoailu escuchando en http://localhost:8000~n"),
    thread_get_message(_).     % mantiene vivo el proceso