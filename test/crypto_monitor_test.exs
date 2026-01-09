defmodule CryptoMonitorTest do
  use ExUnit.Case
  doctest CryptoMonitor

  test "greets the world" do
    assert CryptoMonitor.hello() == :world
  end
end
