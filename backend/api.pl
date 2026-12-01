%% ============================================================
%% CAPA DE API (Servidor HTTP)
%% ============================================================

:- module(api, [iniciar_api/1]).
:- use_module(library(http/thread_httpd)).
:- use_module(library(http/http_dispatch)).
:- use_module(library(http/http_json)).
:- use_module(library(apply)).     
:- use_module(interfaz).         

%% =================================
%% Endpoinds
%% =================================
:- http_handler(root(api/siguiente), manejar_siguiente, [method(post)]).

iniciar_api(Puerto) :-
    http_server(http_dispatch, [port(Puerto)]).

%% =================================
%% Endpoinds(Predicados)
%% =================================
manejar_siguiente(Request) :-
    http_read_json_dict(Request, DictIn),
    RespuestasJson = DictIn.get(respuestas),
    maplist(json_a_respuesta, RespuestasJson, RespuestasProlog),
    
    (   catch(interfaz:siguiente_accion(RespuestasProlog, Accion), _, fail)
    ->  accion_a_json(Accion, JsonOut)
    ;   JsonOut = _{ tipo: "error", mensaje: "Error en el motor lógico" }
    ),
    reply_json_dict(JsonOut).

%% =================================
%% Mappers
%% =================================
json_a_respuesta(Str, si(A)) :- atom_string(Atom, Str), atom_to_term(Atom, si(A), []), !.
json_a_respuesta(Str, no(A)) :- atom_string(Atom, Str), atom_to_term(Atom, no(A), []), !.
json_a_respuesta(_, si(desconocido)).

accion_a_json(preguntar(A), _{ tipo: "preguntar", atributo: A }).
accion_a_json(adivinar(Id, N), _{ tipo: "adivinar", id: Id, nombre: N }).
accion_a_json(sin_preguntas, _{ tipo: "sin_preguntas" }).
accion_a_json(sin_candidatos, _{ tipo: "sin_candidatos" }).