-module(simple_cache).
-behaviour(gen_server).

%% API
-export([start_link/0, get/1, put/2, stop/1]).

%% gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

-record(state, {cache = #{}}).

%%%===================================================================
%%% API
%%%===================================================================

start_link() ->
    gen_server:start_link(?MODULE, [], []).

get(Pid) ->
    gen_server:call(Pid, get_cache).

put(Pid, NewCache) ->
    gen_server:cast(Pid, {update_cache, NewCache}).

stop(Pid) ->
    gen_server:stop(Pid).

%%%===================================================================
%%% gen_server callbacks
%%%===================================================================

init([]) ->
    {ok, #state{}}.

handle_call(get_cache, _From, State) ->
    {reply, State#state.cache, State};

handle_call(_Request, _From, State) ->
    {reply, ok, State}.

handle_cast({update_cache, NewCache}, State) ->
    NewState = State#state{cache = NewCache},
    {noreply, NewState};

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.
