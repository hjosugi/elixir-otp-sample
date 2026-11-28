defmodule TallyTest do
  use ExUnit.Case, async: true

  test "concurrent callers update one process" do
    pid = start_supervised!({Tally.Counter, []})
    results = Enum.to_list(Task.async_stream(1..20, fn _ -> Tally.Counter.add(pid, 1) end))
    assert Enum.sort(Enum.map(results, fn {:ok, value} -> value end)) == Enum.to_list(1..20)
    assert Tally.Counter.value(pid) == 20
  end
end
