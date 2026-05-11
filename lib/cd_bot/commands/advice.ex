defmodule CDBot.Commands.Advice do
  def handle(_msg) do
    get_advice()
  end

  defp get_advice do
    with {:ok, response} <- HTTPoison.get("https://api.adviceslip.com/advice"),
         {:ok, json} <- Jason.decode(response.body),
         advice <- json["slip"]["advice"],
         url_traducao <- URI.encode("https://api.mymemory.translated.net/get?q=#{advice}&langpair=en|pt"),
         {:ok, response_traducao} <- HTTPoison.get(url_traducao),
         {:ok, json_traducao} <- Jason.decode(response_traducao.body) do
      json_traducao["responseData"]["translatedText"]
    else
      _ -> "A API de conselhos ou tradução demorou demais. Tente novamente!"
    end
  end
end
