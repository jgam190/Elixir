defmodule CDBot.Commands.Clima do
  def handle(args) do
    parts = String.split(args, " ", parts: 3)
    city = Enum.at(parts, 0) || ""
    metric = Enum.at(parts, 1) || "metric"
    language = Enum.at(parts, 2) || "pt_br"

    get_clima_response(city, metric, language)
  end

  defp get_clima_response(city, metric, language) do
    case HTTPoison.get("https://api.openweathermap.org/data/2.5/weather?q=#{city}&units=#{metric}&lang=#{language}&appid=a1a8b461f6751d2e332c815d69ad04c0") do
      {:ok, response} ->
        cond do
          response.status_code == 404 ->
            "A cidade informada não foi encontrada, tente novamente."

          true ->
            case Jason.decode(response.body) do
              {:ok, json} ->
                temp = json["main"]["temp"]
                humi = json["main"]["humidity"]
                vento = json["wind"]["speed"]
                desc = json["weather"] |> List.first() |> Map.get("description")
                "O clima em #{city} é de #{desc} com temperatura de #{temp}°C.\nA umidade é de #{humi}% e a velocidade do vento é de #{vento} m/s."

              {:error, _} ->
                "Erro ao processar resposta da API."
            end
        end

      {:error, _} ->
        "Erro ao conectar com a API do clima."
    end
  end
end
