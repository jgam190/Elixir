# CDBot

[![Version](https://img.shields.io/badge/version-0.1.0-blue.svg)](https://github.com/jgam190/ElixirDiscordBot)
[![Elixir](https://img.shields.io/badge/elixir-%3E%3D%201.19-4B275F.svg?logo=elixir)](https://elixir-lang.org)

# Funcionalidades

 Comandos:

| Comando | Descrição |
|
| `!ping` | Teste de conexão com o bot |
| `!pokemon <nome>` | Busca informações sobre um Pokémon |
| `!clima <cidade> <métrica> <linguagem>` | Previsão do tempo para uma cidade |
| `!advice` | Conselho aleatório (traduzido para português) |
| `!lembrar <texto>` | Salva um lembrete |
| `!lembretes` | Lista todos os lembretes salvos |
| `!jogo <nome> ou <id>` | Busca preços de jogos na CheapShark API |

# Requisitos

- [Elixir](https://elixir-lang.org/install.html) ~> 1.19
- [Erlang/OTP](https://www.erlang.org/downloads) ~> 26
- [Discord Bot Token](https://discord.com/developers/applications)
- [OpenWeatherMap API Key](https://openweathermap.org/api) (para comando de clima)


# Clone o repositório

```bash
git clone https://github.com/jgam190/ElixirDiscordBot.git
cd ElixirDiscordBot
```

# Dependências

```bash
mix deps.get
```

# Token Discord

Defina o token em config.exs

config :nostrum,
  token: "Token Discord",
  gateway_intents: :all,
  ffmpeg: false

# Execute o bot

```bash
mix run --no-halt
```

# Configuração

# Criar um Discord Bot Token

1. Acesse o (https://discord.com/developers/applications)
2. Crie uma nova aplicação
3. Vá para a seção "Bot" e clique em "Add Bot"
4. Copie o token e adicione ao arquivo config.exs

# Convidar o Bot para seu Servidor

1. No Discord Developer Portal, vá para "OAuth2" > "URL Generator"
2. Selecione as permissões necessárias ("Send Messages" e "Read Message History")
3. Copie a URL gerada e abra no navegador
4. Selecione o servidor e autorize

# OpenWeatherMap API (Opcional)

1. Crie uma conta em (https://openweathermap.org/api)
2. Gere uma API key em "API keys"
3. Adicione ao id na url https://api.openweathermap.org em clima.ex 

# Uso

Após o bot ser inicializado, use os comandos no Discord:

!ping
# Resposta: Pong!

!pokemon pikachu
# Resposta: pikachu - Tipo: electric - Habilidades: static, lightning-rod - Movimentos: ...

!clima São Paulo metric pt_br
# Resposta: O clima em São Paulo é de céu limpo com temperatura de 25°C...

!advice
# Resposta: Um conselho aleatório traduzido

!lembrar Comprar leite
# Resposta: Lembrete salvo com sucesso!

!lembretes
# Resposta:  **Seus Lembretes:**
#           1. Comprar leite

!jogo The Witcher 3
# Resposta: O jogo The Witcher 3: Wild Hunt está disponível por $9.99...

### GenServer para Estado Compartilhado

O módulo `CDBot.Store.BotStore` é um GenServer que gerencia o estado da aplicação e persistência em JSON:


# Supervisor Tree

Supervisor para gerenciar o ciclo de vida dos processos: