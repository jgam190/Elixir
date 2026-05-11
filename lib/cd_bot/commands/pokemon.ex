defmodule CDBot.Commands.Pokemon do
  def handle(name) do
    get_pokemon_response(name)
  end

  defp get_pokemon_response(name) do
    case HTTPoison.get("https://pokeapi.co/api/v2/pokemon/#{name}") do
      {:ok, response} ->
        cond do
          response.status_code == 404 ->
            "O Pokémon informado não foi encontrado, tente novamente."

          true ->
            case Jason.decode(response.body) do
              {:ok, json} ->
                types = json["types"] |> Enum.map(& &1["type"]["name"]) |> Enum.join(", ")
                abilities = json["abilities"] |> Enum.map(& &1["ability"]["name"]) |> Enum.join(", ")
                moves = json["moves"] |> Enum.take(10) |> Enum.map(& &1["move"]["name"]) |> Enum.join(", ")
                "#{json["name"]} - Tipo: #{types} - Habilidades: #{abilities} - Movimentos: #{moves}"

              {:error, _} ->
                "Erro ao processar resposta da API."
            end
        end

      {:error, _} ->
        "Erro ao conectar com a API do Pokémon."
    end
  end
end
