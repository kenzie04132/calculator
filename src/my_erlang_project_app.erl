%%%-------------------------------------------------------------------
%% @doc my_erlang_project public API
%% @end
%%%-------------------------------------------------------------------

-module(my_erlang_project_app).

-behaviour(application).

-export([start/2, stop/1]).

start(_StartType, _StartArgs) ->
    my_erlang_project_sup:start_link().

stop(_State) ->
    ok.

%% internal functions
