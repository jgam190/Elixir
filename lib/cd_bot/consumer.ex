defmodule CDBot.Consumer do
  use Nostrum.Consumer

  alias Nostrum.Api.Message
  alias Nostrum.Struct.Embed

  def handle_event({:MESSAGE_CREATE, %Nostrum.Struct.Message{content: "!ping", channel_id: channel_id}, _ws}) do
    my_embed =
      %Embed{}
      |> Embed.put_title("Hello!")
      |> Embed.put_description("Pong!")
      |> Embed.put_color(123456)

    Message.create(channel_id, embeds: [my_embed])
  end

  def handle_event({:MESSAGE_CREATE, %Nostrum.Struct.Message{content: "!pokemon " <> name, channel_id: channel_id}, _ws}) do
    Message.create(channel_id, CDBot.Commands.Pokemon.handle(String.trim(name)))
  end

  def handle_event({:MESSAGE_CREATE, %Nostrum.Struct.Message{content: "!clima " <> args, channel_id: channel_id}, _ws}) do
    Message.create(channel_id, CDBot.Commands.Clima.handle(String.trim(args)))
  end

  def handle_event({:MESSAGE_CREATE, %Nostrum.Struct.Message{content: "!advice", channel_id: channel_id}, _ws}) do
    Message.create(channel_id, CDBot.Commands.Advice.handle(nil))
  end

  def handle_event({:MESSAGE_CREATE, %Nostrum.Struct.Message{content: "!lembrar " <> text, channel_id: channel_id}, _ws}) do
    Message.create(channel_id, CDBot.Commands.Lembrete.handle("lembrar", String.trim(text)))
  end

  def handle_event({:MESSAGE_CREATE, %Nostrum.Struct.Message{content: "!lembretes", channel_id: channel_id}, _ws}) do
    Message.create(channel_id, CDBot.Commands.Lembrete.handle("lembretes", ""))
  end

  def handle_event({:MESSAGE_CREATE, %Nostrum.Struct.Message{content: "!jogo " <> name, channel_id: channel_id}, _ws}) do
    Message.create(channel_id, CDBot.Commands.Jogopreco.handle(String.trim(name)))
  end

  # Catch-all para mensagens não reconhecidas
  def handle_event({_event, _msg, _ws}) do
    :ignore
  end
end
