defmodule CDBot.Store.BotStore do
  use GenServer

  @arquivo_favoritos "favoritos.json"


  def start_link(_opts) do
    GenServer.start_link(__MODULE__, :ok, name: :bot_store)
  end

  def get_favoritos do
    GenServer.call(:bot_store, :get_favoritos)
  end

  def save_favoritos(data) do
    GenServer.call(:bot_store, {:save_favoritos, data})
  end

  # Callbacks
  def init(:ok) do
    initial_data = carregar_json()
    {:ok, %{data: initial_data, json_path: @arquivo_favoritos}}
  end

  def handle_call(:get_favoritos, _from, state) do
    {:reply, state.data, state}
  end

  def handle_call({:save_favoritos, data}, _from, state) do
    case salvar_json(data, state.json_path) do
      :ok -> {:reply, :ok, %{state | data: data}}
      :error -> {:reply, :error, state}
    end
  end


  defp carregar_json do
    case File.read(@arquivo_favoritos) do
      {:ok, content} ->
        case Jason.decode(content) do
          {:ok, data} -> data
          {:error, _} -> %{}
        end
      {:error, _} -> %{}
    end
  end

  defp salvar_json(data, caminho) do
    case Jason.encode(data) do
      {:ok, json_content} ->
        File.write(caminho, json_content)
      {:error, _} ->
        :error
    end
  end
end
