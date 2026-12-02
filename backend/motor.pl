%% ============================================================
%% MOTOR AKINOAILU - CARGADOR Y ARRANQUE
%% ============================================================
%% Se ejecuta desde la carpeta backend con:
%%     swipl -g main motor.pl
%% ============================================================

:- use_module(db).
:- use_module(estrategia).
:- use_module(interfaz).
:- use_module(api).

%% main
%  Arranca el servidor HTTP y mantiene vivo el proceso.
main :-
    iniciar_api(8000),
    format("Akinoailu escuchando en http://localhost:8000~n"),
    % http_server/2 arranca hilos en segundo plano y retorna enseguida.
    % Sin esta espera, el hilo principal terminaría y el programa se cerraría.
    thread_get_message(_).
