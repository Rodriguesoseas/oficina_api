# Oficina API

API Rails 8.1 para gestão de oficina de motos. Consumida pelo app Flutter em `../oficina_app`.

## Stack

- **Rails 8.1.3** (API-only)
- **PostgreSQL** (via socket Unix no WSL)
- **Alba** (serialização JSON)
- **Pagy** (paginação)
- **rack-cors** (CORS)
- Autenticação por token `Bearer` via `API_TOKEN`

## Setup

```bash
bundle install
bin/rails db:setup
bin/rails db:seed
API_TOKEN=dev-token bin/rails server -b 0.0.0.0 -p 3000
```

## Rotas da API

### Clientes
| Método | Rota | Descrição |
|--------|------|-----------|
| `GET` | `/api/v1/clientes?q=` | Buscar clientes (nome ou telefone) |
| `GET` | `/api/v1/clientes/:id` | Detalhe do cliente com motos |
| `POST` | `/api/v1/clientes` | Criar cliente |
| `PATCH` | `/api/v1/clientes/:id` | Atualizar cliente |
| `DELETE` | `/api/v1/clientes/:id` | Excluir cliente |

### Motos
| Método | Rota | Descrição |
|--------|------|-----------|
| `GET` | `/api/v1/motos/:id` | Detalhe da moto com resumo de OS |
| `POST` | `/api/v1/motos` | Cadastrar moto |

### Estoque
| Método | Rota | Descrição |
|--------|------|-----------|
| `GET` | `/api/v1/item_estoques` | Listar (filtro: `?todos=true`, `?estoque_baixo=true`) |
| `GET` | `/api/v1/item_estoques/:id` | Detalhe do item |
| `POST` | `/api/v1/item_estoques` | Criar item |
| `PATCH` | `/api/v1/item_estoques/:id` | Atualizar item |

### Ordens de Serviço
| Método | Rota | Descrição |
|--------|------|-----------|
| `GET` | `/api/v1/ordem_servicos/recentes` | Últimas 20 OS (filtro: `?status=`, `?q=`) |
| `GET` | `/api/v1/ordem_servicos/prazos` | OS com prazo (para agenda) |
| `GET` | `/api/v1/ordem_servicos/:id` | Detalhe da OS com itens |
| `POST` | `/api/v1/ordem_servicos` | Criar OS |
| `PATCH` | `/api/v1/ordem_servicos/:id` | Atualizar OS |
| `PATCH` | `/api/v1/ordem_servicos/:id/status` | Alterar status (`aberta`/`finalizada`) |

### Dashboard
| Método | Rota | Descrição |
|--------|------|-----------|
| `GET` | `/api/v1/dashboard` | Métricas: motos na oficina, entregas, estoque baixo, faturamento |

## Segurança

- Token via `ENV.fetch("API_TOKEN")` (falha rápido se não definido)
- Comparação em tempo constante (`secure_compare`)
- CORS restritivo: exige `CORS_ORIGINS` em produção
- Headers de segurança: `X-Frame-Options`, `X-Content-Type-Options`, etc.
- Exceções logadas internamente sem vazar detalhes ao cliente

## Produção

```bash
API_TOKEN=<token> CORS_ORIGINS=https://seudominio.com bin/rails server -e production -p 3000
```

Configuração para deploy em `render.yaml`.
