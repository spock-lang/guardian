defmodule Guardian.StringifyKeysStructDstTest do
  use ExUnit.Case, async: true

  test "stringify_keys/1 preserves structs instead of crashing with Protocol.UndefinedError" do
    dt = ~U[2026-01-01 00:00:00Z]
    uri = URI.parse("https://example.com")
    result = Guardian.stringify_keys(%{issued_at: dt, nested: [%{uri: uri}]})

    assert result == %{"issued_at" => dt, "nested" => [%{"uri" => uri}]}
  end
end
