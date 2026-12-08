%% motor.pl - Punto de entrada del backend Prolog.

:- use_module(api).

%% main/0: inicia la API en el puerto 8000 y mantiene vivo el proceso servidor.
main :-
    iniciar_api(8000),
    format("Akinoailu escuchando en http://localhost:8000~n"),
    thread_get_message(_).
