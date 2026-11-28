defmodule Tally.Counter do
  use GenServer

  def start_link(options), do: GenServer.start_link(__MODULE__, 0, options)
  def add(server, amount) when is_integer(amount), do: GenServer.call(server, {:add, amount})
  def value(server), do: GenServer.call(server, :value)

  @impl true
  def init(initial), do: {:ok, initial}

  @impl true
  def handle_call({:add, amount}, _from, total) do
    updated = total + amount
    {:reply, updated, updated}
  end

  def handle_call(:value, _from, total), do: {:reply, total, total}
end

defmodule Tally.Application do
  use Application

  @impl true
  def start(_type, _args) do
    Supervisor.start_link([{Tally.Counter, name: Tally.Counter}],
      strategy: :one_for_one,
      name: Tally.Supervisor
    )
  end
end
