# 🪙 Rails CryptoCurrency Tracker

Aplicação desenvolvida em **Ruby on Rails** que consome a **API da CoinMarketCap** para exibir informações atualizadas sobre criptomoedas, incluindo preço, variação, capitalização de mercado e outros indicadores relevantes.

---

## 📌 Funcionalidades

- 🔍 Listar principais criptomoedas com dados atualizados
- 📈 Exibir preço atual, variação 24h, volume e market cap
- 🧩 Integração direta com a **CoinMarketCap API**
<!-- - 💱 Conversão de valores para diferentes moedas fiat
- ⭐ Favoritar criptomoedas (opcional)
- 🕒 Atualização periódica via jobs (sidekiq/cron opcional) -->

---

## 🛠️ Tecnologias Utilizadas

- **Ruby on Rails** (API ou MVC)
- **CoinMarketCap API**
- **Faraday / HTTParty** (para requisições HTTP)
<!-- - **PostgreSQL** (ou outro banco suportado)
- **Redis + Sidekiq** (opcional para atualizações em background) -->

---

## 🚀 Instalação e Execução

### 1️⃣ Clone o repositório

```bash
git clone https://github.com/Grazziano/rails-crypto.git
cd rails-crypto
```

### 2️⃣ Instale as dependências

```bash
bundle install
```

### 3️⃣ Configure suas credenciais da API

Crie o arquivo `.env` ou use as credenciais do Rails:

```env
CMC_PRO_API_KEY=your_api_key_here
```

<!-- Ou no Rails Credentials:

```bash
EDITOR="nano" rails credentials:edit
```

```yml
coinmarketcap:
  api_key: your_api_key_here
``` -->

---

<!-- ## 🔗 Integração com CoinMarketCap API

Exemplo de serviço simples para consumir a API:

```ruby
class CoinmarketcapService
  include HTTParty
  base_uri "https://pro-api.coinmarketcap.com/v1"

  def list_cryptos(limit = 10)
    self.class.get(
      "/cryptocurrency/listings/latest",
      headers: { "X-CMC_PRO_API_KEY" => ENV["COINMARKETCAP_API_KEY"] },
      query: { limit: limit, convert: "USD" }
    )
  end
end
``` -->

<!-- --- -->

## ▶️ Rodando o servidor

```bash
rails server
```

Acesse:

```
http://localhost:3000
```

---

<!-- ## 📂 Estrutura Sugerida

```
/app
  /controllers
  /services
    coinmarketcap_service.rb
  /views
/config
/db
```

---

## 🧪 Testes

```bash
bundle exec rspec
```

--- -->

## 📜 Licença

Este projeto está sob a licença MIT.
Sinta-se livre para usar e modificar.
