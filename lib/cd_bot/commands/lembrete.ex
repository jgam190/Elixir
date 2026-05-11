defmodule CDBot.Commands.Lembrete do


  alias CDBot.Store.BotStore

  def handle("lembrar", texto) do
    salvar_lembrete(texto)
  end

  def handle("lembretes", _texto) do
    listar_lembretes()
  end

  defp salvar_lembrete(texto) do
    if texto == "" do
      "Por favor, forneça o texto do lembrete. Ex: !lembrar Comprar leite"
    else

      dados = BotStore.get_favoritos()
      lembretes = Map.get(dados, "lembretes", [])


      novo_lembrete = %{
        "id" => length(lembretes) + 1,
        "texto" => texto,
        "criado_em" => DateTime.utc_now() |> DateTime.to_iso8601()
      }


      lembretes_atualizados = [novo_lembrete | lembretes]
      dados_atualizados = Map.put(dados, "lembretes", lembretes_atualizados)


      case BotStore.save_favoritos(dados_atualizados) do
        :ok -> "Lembrete salvo com sucesso!\nUse !lembretes para ver todos."
        :error -> "Erro ao salvar lembrete. Tente novamente."
      end
    end
  end

  defp listar_lembretes do
    dados = BotStore.get_favoritos()
    lembretes = Map.get(dados, "lembretes", [])

    if length(lembretes) == 0 do
      "Nenhum lembrete salvo ainda.\nUse !lembrar <texto> para criar um."
    else
      mensagem = "**Seus Lembretes:**\n\n"

      lembretes_formatados =
        lembretes
        |> Enum.take(10)
        |> Enum.with_index()
        |> Enum.map(fn {lembrete, index} ->
          "#{index + 1}. #{lembrete["texto"]}"
        end)

      mensagem <> Enum.join(lembretes_formatados, "\n")
    end
  end
end
