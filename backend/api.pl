%% ============================================================
%% CAPA DE API (Servidor HTTP)
%% ============================================================
:- module(api, [iniciar_api/1]).

:- use_module(library(http/thread_httpd)).
:- use_module(library(http/http_dispatch)).
:- use_module(library(http/http_json)).
:- use_module(library(apply)).
:- use_module(interfaz).

:- http_handler(root(api/siguiente), manejar_siguiente, [method(post)]).

iniciar_api(Puerto) :-
    http_server(http_dispatch, [port(Puerto)]).

%% Contrato: POST {"respuestas":[{"clave":"hombre","valor":"si|no"}]}
manejar_siguiente(Request) :-
    catch(procesar(Request), Error, responder_error(Error)).

procesar(Request) :-
    http_read_json_dict(Request, DictIn),
    (   get_dict(respuestas, DictIn, Lista),
        is_list(Lista),
        maplist(json_a_respuesta, Lista, Respuestas)
    ->  true
    ;   throw(peticion_invalida)
    ),
    (   siguiente_accion(Respuestas, Accion)
    ->  accion_a_json(Accion, Json),
        reply_json_dict(Json)
    ;   throw(motor_sin_respuesta)
    ).

responder_error(peticion_invalida) :-
    !,
    reply_json_dict(_{tipo:"error", mensaje:"Petición inválida"}, [status(400)]).
responder_error(Error) :-
    print_message(error, Error),
    reply_json_dict(_{tipo:"error", mensaje:"Error en el motor lógico"}, [status(500)]).

json_a_respuesta(D, R) :-
    is_dict(D),
    get_dict(clave, D, AS),
    get_dict(valor, D, VS),
    string(AS),
    string(VS),
    atom_string(A, AS),
    atom_string(V, VS),
    valor_respuesta(V, A, R).

valor_respuesta(si, A, si(A)).
valor_respuesta(no, A, no(A)).

accion_a_json(preguntar(Clave, Pregunta), _{tipo:"preguntar", clave:Clave, pregunta:Pregunta}).
accion_a_json(adivinar(Id, N), _{tipo:"adivinar", id:Id, nombre:N}).
accion_a_json(sin_preguntas, _{tipo:"sin_preguntas"}).
accion_a_json(sin_candidatos, _{tipo:"sin_candidatos"}).
