%% main.pl - Punto de entrada del backend Prolog.

:- use_module(api).
:- use_module(logica/conocimiento).

%% main/0: carga el conocimiento, inicia la API en el puerto 8000 y mantiene
%% vivo el proceso servidor.

main :-
    cargar_conocimiento,
    iniciar_api(8000),
    format("Akinoailu escuchando en http://localhost:8000~n"),
    thread_get_message(_).
