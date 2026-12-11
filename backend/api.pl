%% api.pl - Adaptador HTTP entre React y el motor lógico.
%% Valida las respuestas JSON, decide la acción siguiente y la serializa.

:- module(api, [iniciar_api/1]).

:- use_module(library(http/thread_httpd)).
:- use_module(library(http/http_dispatch)).
:- use_module(library(http/http_json)).
:- use_module(library(apply)).
:- use_module(logica/estadisticas, [estadisticas/3]).
:- use_module(logica/preguntas, [mejor_pregunta/4]).
:- use_module(logica/filtrado, [unico_candidato/3]).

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

%% siguiente_accion(+Respuestas, -Accion): calcula estadísticas y decide el
%% siguiente paso: sin_candidatos, adivinar(Id, Nombre), preguntar(Id, Pregunta)
%% o sin_preguntas.

siguiente_accion(Respuestas, Accion) :-
    estadisticas(Respuestas, Total, Cuentas),
    decidir_accion(Total, Cuentas, Respuestas, Accion).

%% decidir_accion(+Total, +Cuentas, +Respuestas, -Accion): resuelve los casos
%% terminales o delega en mejor_pregunta/4 cuando quedan varios candidatos.

decidir_accion(0, _Cuentas, _Respuestas, sin_candidatos) :- !.
decidir_accion(1, _Cuentas, Respuestas, adivinar(Id, Nombre)) :- !,
    unico_candidato(Respuestas, Id, Nombre).
decidir_accion(Total, Cuentas, Respuestas, Accion) :-
    (   mejor_pregunta(Respuestas, Total, Cuentas, cuenta(Id, Pregunta, _))
    ->  Accion = preguntar(Id, Pregunta)
    ;   Accion = sin_preguntas
    ).

%% responder_error(+Error): traduce los errores del procesamiento a respuestas HTTP.

responder_error(peticion_invalida) :- !,
    reply_json_dict(_{tipo:"error", mensaje:"Petición inválida"}, [status(400)]).
responder_error(Error) :-
    print_message(error, Error),
    reply_json_dict(_{tipo:"error", mensaje:"Error en el motor lógico"}, [status(500)]).

%% json_a_respuesta(+Dict, -Respuesta): convierte {clave, valor} en si(Id) o no(Id)
%% con el id numérico del atributo.

json_a_respuesta(Dict, Respuesta) :-
    is_dict(Dict),
    get_dict(clave, Dict, Id),
    get_dict(valor, Dict, Valor),
    integer(Id),
    string(Valor),
    atom_string(Atom, Valor),
    respuesta(Atom, Id, Respuesta).

%% respuesta(+Atom, +Id, -Respuesta): término lógico de la respuesta.

respuesta(si, Id, si(Id)).
respuesta(no, Id, no(Id)).

%% accion_a_json(+Accion, -Json): convierte cada acción del motor al formato de la API.

accion_a_json(preguntar(Clave, Pregunta), _{tipo:"preguntar", clave:Clave, pregunta:Pregunta}).
accion_a_json(adivinar(Id, N), _{tipo:"adivinar", id:Id, nombre:N}).
accion_a_json(sin_preguntas, _{tipo:"sin_preguntas"}).
accion_a_json(sin_candidatos, _{tipo:"sin_candidatos"}).
