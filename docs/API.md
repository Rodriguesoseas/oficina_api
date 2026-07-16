# API Oficina — v1

Base URL: `/api/v1`

Autenticação: `Authorization: Bearer <API_TOKEN>`

## Endpoints

| Método | Rota | Descrição |
|--------|------|-----------|
| GET | `/clientes?q=` | Buscar clientes |
| POST | `/clientes` | Criar cliente |
| GET | `/clientes/:id` | Detalhe com motos |
| PATCH | `/clientes/:id` | Atualizar |
| GET | `/clientes/:id/motos` | Motos do cliente |
| POST | `/motos` | Criar moto |
| GET | `/motos/buscar?placa=` | Buscar por placa |
| GET | `/motos/:id` | Detalhe |
| PATCH | `/motos/:id` | Atualizar |
| GET | `/motos/:id/historico` | Histórico paginado |
| GET | `/tipo_servicos` | Catálogo ativo |
| GET | `/item_estoques` | Estoque ativo |
| POST | `/atendimentos/rapido` | Atendimento rápido |
| GET | `/ordem_servicos/recentes` | Últimas 20 OS |
| GET | `/ordem_servicos/:id` | Detalhe OS |

## Atendimento rápido

```json
POST /api/v1/atendimentos/rapido
{
  "modo": "avulso",
  "tipo_servico_id": 1,
  "valor_mao_obra": 50.00,
  "itens": [
    { "item_estoque_id": 1, "quantidade": 1 }
  ]
}
```

## Erros

```json
{
  "error": {
    "code": "insufficient_stock",
    "message": "Estoque insuficiente para Óleo 1L",
    "details": { "item_estoque_id": 1, "disponivel": 0 }
  }
}
```
