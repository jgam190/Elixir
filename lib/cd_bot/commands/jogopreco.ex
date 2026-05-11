defmodule CDBot.Commands.Jogopreco do
  def handle(name) do
    with {:ok, id} <- Integer.parse(name) do
      get_jogo_response(id)
    else
      _ ->
        get_jogo_response_by_name(name)
    end
  end

  defp get_jogo_response(id) do
    case HTTPoison.get("https://www.cheapshark.com/api/1.0/games?id=#{id}") do
      {:ok, response} ->
        cond do
          response.status_code == 404 ->
            "O jogo informado não foi encontrado, tente novamente."

          true ->
            case Jason.decode(response.body) do
              {:ok, json} ->
                name = json["info"]["title"]
                thumb = json["info"]["thumb"]
                preco = json["deals"] |> List.first() |> Map.get("price")
                "O jogo #{name} está disponível por $#{preco} na steam.\n#{thumb}"

              {:error, _} ->
                "Erro ao processar resposta da API."
            end
        end

      {:error, _} ->
        "Erro ao conectar com a API."
    end
  end

  defp get_jogo_response_by_name(name) do
    case HTTPoison.get("https://www.cheapshark.com/api/1.0/games?title=#{name}") do
      {:ok, response} ->
        cond do
          response.status_code == 404 ->
            "O jogo informado não foi encontrado, tente novamente."

          true ->
            case Jason.decode(response.body) do
              {:ok, json} ->
                if Enum.empty?(json) do
                  "O jogo informado não foi encontrado, tente novamente."
                else
                  game = List.first(json)
                  get_jogo_response(game["gameID"])
                end

              {:error, _} ->
                "Erro ao processar resposta da API."
            end
        end

      {:error, _} ->
        "Erro ao conectar com a API."
    end
  end
end
