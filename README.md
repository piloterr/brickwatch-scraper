<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Brickwatch Scraper API by Piloterr – scrape Brickwatch data as JSON" width="100%"></a>
</p>

# Brickwatch Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Brickwatch Scraper API** lets you extract public data from Brickwatch as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Brickwatch Search API** — Search Brickwatch France in English and return set cards with the current price.
- **Brickwatch Set API** — Read a Brickwatch set, including the current price, the Lego retail price, and retailer offers.

Use it for price monitoring, assortment tracking, competitor analysis, product research or catalog enrichment.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Brickwatch Search API](#brickwatch-search-api) | `/v2/brickwatch/search` | 200 | Search Brickwatch France in English and return set cards with the current price. |
| [Brickwatch Set API](#brickwatch-set-api) | `/v2/brickwatch/set` | 200 | Read a Brickwatch set, including the current price, the Lego retail price, and retailer offers. |

## Table of contents

- [How it works](#how-it-works)
- [Brickwatch Search API](#brickwatch-search-api)
- [Brickwatch Set API](#brickwatch-set-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Brickwatch Search API

Search Brickwatch France in English and return set cards with the current price.

`GET | POST https://api.piloterr.com/v2/brickwatch/search` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword or an en-FR Brickwatch search URL. |
| `page` | number | — | Page number, starting at 1. |
| `return_page_source` | boolean | — | Return the page HTML instead of the parsed search. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/brickwatch/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "star wars",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type BrickwatchSearch = {
  results?: {
    url?: string;
    image?: string;
    price?: number;
    title?: string;
    set_id?: string;
    currency?: string;
    is_sold_out?: boolean;
    rrp_display?: string;
    price_display?: string;
    difference_display?: string;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "star wars",
});

const response = await fetch(`https://api.piloterr.com/v2/brickwatch/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as BrickwatchSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/brickwatch/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "star wars"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "url": "https://www.brickwatch.net/en-FR/set/75407/Brick-Built-Star-Wars-Logo.html",
      "image": "https://cdn.kiobi.com/images/brickwatch/sets/75407m.jpg",
      "price": 49.58,
      "title": "Brick-Built Star Wars™ Logo (75407)",
      "set_id": "75407",
      "currency": "EUR",
      "is_sold_out": false,
      "rrp_display": "- € 20.41 (29%)",
      "price_display": "€ 49.58",
      "difference_display": "+ € 2.60 (6%)"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 44,
    "total_pages": 1,
    "total_results": 44
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].url` | string |  |
| `results[].image` | string |  |
| `results[].price` | number |  |
| `results[].title` | string |  |
| `results[].set_id` | string |  |
| `results[].currency` | string |  |
| `results[].is_sold_out` | boolean |  |
| `results[].rrp_display` | string |  |
| `results[].price_display` | string |  |
| `results[].difference_display` | string |  |
| `pagination` | object |  |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Brickwatch Set API

Read a Brickwatch set, including the current price, the Lego retail price, and retailer offers.

`GET | POST https://api.piloterr.com/v2/brickwatch/set` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | en-FR Brickwatch set URL. |
| `return_page_source` | boolean | — | Return the page HTML instead of the parsed set. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/brickwatch/set",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.brickwatch.net/en-FR/set/75192/Millennium-Falcon.html",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type BrickwatchSet = {
  age?: string;
  url?: string;
  brand?: string;
  image?: string;
  price?: number;
  title?: string;
  offers?: {
    url?: string;
    price?: number;
    store?: string;
    rating?: number;
    currency?: string;
    store_id?: string;
    available?: boolean;
    description?: string;
    price_display?: string;
    delivered_price?: number;
    delivered_price_display?: string;
  }[];
  set_id?: string;
  currency?: string;
  piece_count?: number;
  price_display?: string;
  compare_at_price?: number;
  compare_at_price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.brickwatch.net/en-FR/set/75192/Millennium-Falcon.html",
});

const response = await fetch(`https://api.piloterr.com/v2/brickwatch/set?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as BrickwatchSet;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/brickwatch/set
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.brickwatch.net/en-FR/set/75192/Millennium-Falcon.html"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "age": "16+",
  "url": "https://www.brickwatch.net/en-FR/set/75192/Millennium-Falcon.html",
  "brand": "LEGO",
  "image": "https://cdn.kiobi.com/images/brickwatch/sets/75192.png",
  "price": 594.99,
  "title": "LEGO Millennium Falcon™ (75192)",
  "offers": [
    {
      "url": "https://www.brickwatch.net/en-FR/go/5/75192",
      "price": 594.99,
      "store": "LEGO.com FR",
      "rating": 5,
      "currency": "EUR",
      "store_id": "5",
      "available": true,
      "description": "Millennium Falcon™",
      "price_display": "€ 594.99",
      "delivered_price": 594.99,
      "delivered_price_display": "€ 594.99"
    }
  ],
  "set_id": "75192",
  "currency": "EUR",
  "piece_count": 7541,
  "price_display": "€ 594.99",
  "compare_at_price": 849.99,
  "compare_at_price_display": "€ 849.99"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `age` | string |  |
| `url` | string |  |
| `brand` | string |  |
| `image` | string |  |
| `price` | number |  |
| `title` | string |  |
| `offers[]` | object[] |  |
| `offers[].url` | string |  |
| `offers[].price` | number |  |
| `offers[].store` | string |  |
| `offers[].rating` | integer |  |
| `offers[].currency` | string |  |
| `offers[].store_id` | string |  |
| `offers[].available` | boolean |  |
| `offers[].description` | string |  |
| `offers[].price_display` | string |  |
| `offers[].delivered_price` | number |  |
| `offers[].delivered_price_display` | string |  |
| `set_id` | string |  |
| `currency` | string |  |
| `piece_count` | integer |  |
| `price_display` | string |  |
| `compare_at_price` | number |  |
| `compare_at_price_display` | string |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Search | Set |
|---|---|---|
| cURL (Bash) | [`search`](examples/curl/search.sh) | [`set`](examples/curl/set.sh) |
| PHP | [`search`](examples/php/search.php) | [`set`](examples/php/set.php) |
| C# | [`search`](examples/csharp/Search.cs) | [`set`](examples/csharp/Set.cs) |
| Go | [`search`](examples/go/search.go) | [`set`](examples/go/set.go) |
| Java | [`search`](examples/java/SearchExample.java) | [`set`](examples/java/SetExample.java) |
| Ruby | [`search`](examples/ruby/search.rb) | [`set`](examples/ruby/set.rb) |
| Node.js | [`search`](examples/nodejs/search.mjs) | [`set`](examples/nodejs/set.mjs) |

## Practical use cases

- **Price monitoring** — Track prices, promotions and availability over time to react to competitors.
- **Assortment & catalog tracking** — Follow new products, delisted items and category changes.
- **Competitor analysis** — Benchmark ranges, brands and positioning across retailers.
- **Product research** — Spot best-sellers and trends from search results.
- **Catalog enrichment** — Pull titles, images and attributes into your PIM or marketplace listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Brickwatch plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Brickwatch?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/brickwatch/search` **200**, `/v2/brickwatch/set` **200**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the Brickwatch API return?

Each endpoint returns structured JSON: **Brickwatch Search** — `results[]`, `results[].url`, `results[].image`, `results[].price`, `results[].title`, `results[].set_id`; **Brickwatch Set** — `age`, `url`, `brand`, `image`, `price`, `title`.

### How do I paginate Brickwatch results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Can I get the raw HTML instead of JSON?

Yes. Set `return_page_source=true` and the response becomes `{"result": "..."}` with the page source.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [About You Scraper API](https://github.com/piloterr/aboutyou-scraper)
- [Action Scraper API](https://github.com/piloterr/action-scraper)
- [Adidas Scraper API](https://github.com/piloterr/adidas-scraper)
- [Aeromotors Scraper API](https://github.com/piloterr/aeromotors-scraper)
- [Aldi Scraper API](https://github.com/piloterr/aldi-scraper)
- [Alibaba Scraper API](https://github.com/piloterr/alibaba-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Brickwatch is a trademark of its respective owner. This repository is not affiliated with or endorsed by Brickwatch. Examples are released under the MIT license.</sub>
