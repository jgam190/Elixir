defmodule CDBot.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      {CDBot.Store.BotStore, [name: :bot_store]},
      # Starts a worker by calling: CDBot.Worker.start_link(arg)
      # {CDBot.Worker, arg}
      CDBot.Consumer
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: CDBot.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
