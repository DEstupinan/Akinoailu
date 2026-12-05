%% ============================================================
%% MOTOR AKINOAILU - CARGADOR Y ARRANQUE
%% Ejecutar desde backend: swipl -g main motor.pl
%% ============================================================
:- use_module(api).

main :-
    iniciar_api(8000),
    format("Akinoailu escuchando en http://localhost:8000~n"),
    thread_get_message(_).
