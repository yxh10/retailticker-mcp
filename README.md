# RetailTicker MCP Server & Open Data Examples

[![Glama MCP connector](https://glama.ai/mcp/connectors/com.retailticker/prices/badges/score.svg)](https://glama.ai/mcp/connectors/com.retailticker/prices)

Hosted remote [Model Context Protocol (MCP)](https://modelcontextprotocol.io/) server and REST API examples for **New Zealand supermarket and pharmacy prices**, weekly grocery basket benchmarks, store coverage, and multi-year price history — powered by [RetailTicker](https://retailticker.com/) and [Grosave](https://grosave.co.nz/).

- **Remote MCP endpoint (Streamable HTTP):** `https://api.retailticker.com/mcp`
- **Official MCP Registry:** [`com.retailticker/prices`](https://registry.modelcontextprotocol.io/v0.1/servers/com.retailticker%2Fprices/versions/latest)
- **Glama Connector:** [`glama.ai/mcp/connectors/com.retailticker/prices`](https://glama.ai/mcp/connectors/com.retailticker/prices)
- **AI Agent Guide:** [`https://retailticker.com/developers/agents`](https://retailticker.com/developers/agents)
- **OpenAPI Spec:** [`https://retailticker.com/developers/openapi.json`](https://retailticker.com/developers/openapi.json)
- **Weekly NZ Grocery Basket Index:** [`https://retailticker.com/data/basket`](https://retailticker.com/data/basket)

---

## Quick Connect (No Local Install Required)

### Claude Code
```bash
claude mcp add --transport http retailticker https://api.retailticker.com/mcp
```

### Cursor / VS Code / Generic MCP Client (`.mcp.json`)
```json
{
  "mcpServers": {
    "retailticker": {
      "type": "http",
      "url": "https://api.retailticker.com/mcp"
    }
  }
}
```

### Try Without a Key (cURL)
```bash
curl --fail-with-body 'https://api.retailticker.com/mcp' \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json, text/event-stream' \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"compare_public_prices","arguments":{"product":"paracetamol"}}}'
```

---

## Available MCP Tools (18 Read-Only Tools)

### Free — No API Key Required (0 Data Units)
| Tool | Description |
| --- | --- |
| `get_grocery_basket` | Weekly 41-item NZ Grocery Basket Index by chain, region, and item |
| `get_basket_series` | Published historical weekly basket releases, oldest first |
| `get_regional_summary` | Weekly NZ regional grocery basket average compared with national average |
| `get_data_coverage` | Store observation coverage across NZ supermarket and pharmacy chains (48-hour window) |
| `compare_public_prices` | Weekly same-pack price comparison across selected NZ stores (`milk` or `paracetamol`) |

### Keyed Live Access (`Authorization: Bearer <API_KEY>`)
For arbitrary products, specific branches across 900+ NZ stores, shopping lists, and multi-year price history, create an API key at [`https://retailticker.com/developers/keys`](https://retailticker.com/developers/keys) (see [pricing & plans](https://retailticker.com/developers/pricing)):

- `list_banners`, `find_stores`, `find_products`, `resolve_products`
- `compare_prices`, `compare_basket`, `compare_shopping_list`
- `get_price_history`, `get_price_changes`, `check_price_value`, `find_alternatives`
- `get_usage`, `estimate_cost`

---

## Worked Notebooks (NZ Grocery Basket Index)

This repository mirrors the public starter notebooks for reading the keyless weekly CSV and JSON series:
- [`notebooks/nz-grocery-basket.ipynb`](notebooks/nz-grocery-basket.ipynb) — Python notebook
- [`notebooks/nz-grocery-basket.R`](notebooks/nz-grocery-basket.R) — R script

Methodology and Stats NZ Food Price Index comparison: [`https://retailticker.com/data/basket/methodology`](https://retailticker.com/data/basket/methodology).

---

## Licence & Attribution

- The configuration files and example notebooks in this repository are MIT-licensed (see [`LICENSE`](LICENSE)).
- All RetailTicker datasets, basket downloads, and API/MCP responses are governed by the [RetailTicker Data Licence](https://retailticker.com/developers/data-licence): quote figures with credit to RetailTicker; dataset and extract resale is prohibited.
