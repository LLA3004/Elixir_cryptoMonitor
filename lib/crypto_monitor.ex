defmodule CryptoMonitor do
  use GenServer

  # --- Client API (O que o usuário chama) ---

  def start_link(symbol) do
    GenServer.start_link(__MODULE__, symbol, name: String.to_atom(symbol))
  end

  # --- Server Callbacks (A lógica interna) ---

  @impl true
  def init(symbol) do
    IO.puts("🚀 Iniciando monitoramento para: #{symbol}")
    schedule_update() # Agenda a primeira atualização
    {:ok, %{symbol: symbol, price: 0}}
  end

  @impl true
  def handle_info(:update, state) do
    # Simula uma chamada de API gerando um preço aleatório
    new_price = Enum.random(40_000..60_000)
    
    IO.puts("📈 [#{state.symbol}] Preço atual: US$ #{new_price}")

    schedule_update() # Reagenda para daqui a 5 segundos
    {:noreply, %{state | price: new_price}}
  end

  defp schedule_update do
    # Envia uma mensagem para si mesmo após 5000ms
    Process.send_after(self(), :update, 5000)
  end
end