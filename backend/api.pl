%% api.pl - Adaptador HTTP entre React y el motor lógico.
%% Valida las respuestas JSON y serializa la acción devuelta por interfaz.

:- module(api, [iniciar_api/1]).

:- use_module(library(http/thread_httpd)).
:- use_module(library(http/http_dispatch)).
:- use_module(library(http/http_json)).
:- use_module(library(apply)).
:- use_module(interfaz).

:- http_handler(root(api/siguiente), manejar_siguiente, [method(post)]).

%% iniciar_api(+Puerto): inicia el servidor HTTP en el puerto indicado.
iniciar_api(Puerto) :-
    http_server(http_dispatch, [port(Puerto)]).

%% manejar_siguiente(+Request): atiende POST /api/siguiente y gestiona errores.
manejar_siguiente(Request) :-
    catch(procesar(Request), Error, responder_error(Error)).

%% procesar(+Request): valida el JSON, consulta siguiente_accion/2 y responde.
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

%% responder_error(+Error): traduce los errores del procesamiento a respuestas HTTP.
responder_error(peticion_invalida) :-
    !,
    reply_json_dict(_{tipo:"error", mensaje:"Petición inválida"}, [status(400)]).
responder_error(Error) :-
    print_message(error, Error),
    reply_json_dict(_{tipo:"error", mensaje:"Error en el motor lógico"}, [status(500)]).

%% json_a_respuesta(+Dict, -Respuesta): convierte una entrada JSON en si(Clave) o no(Clave).
json_a_respuesta(D, R) :-
    is_dict(D),
    get_dict(clave, D, AS),
    get_dict(valor, D, VS),
    string(AS),
    string(VS),
    atom_string(A, AS),
    atom_string(V, VS),
    valor_respuesta(V, A, R).

%% valor_respuesta(+Valor, +Clave, -Respuesta): construye el término lógico de la respuesta.
valor_respuesta(si, A, si(A)).
valor_respuesta(no, A, no(A)).

%% accion_a_json(+Accion, -Json): convierte cada acción del motor al formato de la API.
accion_a_json(preguntar(Clave, Pregunta), _{tipo:"preguntar", clave:Clave, pregunta:Pregunta}).
accion_a_json(adivinar(Id, N), _{tipo:"adivinar", id:Id, nombre:N}).
accion_a_json(sin_preguntas, _{tipo:"sin_preguntas"}).
accion_a_json(sin_candidatos, _{tipo:"sin_candidatos"}).
