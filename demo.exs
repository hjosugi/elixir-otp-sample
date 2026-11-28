alias Tally.Counter
1..5 |> Task.async_stream(fn n -> Counter.add(Counter, n) end) |> Stream.run()
IO.puts("total=#{Counter.value(Counter)}")
:ok = Supervisor.terminate_child(Tally.Supervisor, Counter)
{:ok, _new_pid} = Supervisor.restart_child(Tally.Supervisor, Counter)
IO.puts("after_restart=#{Counter.value(Counter)}")
