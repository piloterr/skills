---
name: piloterr-market-data
description: Get structured public market data with the Piloterr API - company profiles by domain, job listings, marketplace products (Amazon, eBay, Walmart) and real estate listings (Zillow, Realtor.com, Rightmove, Idealista, SeLoger, Leboncoin). Use for company research, hiring trends, product and price checks, and property market lookups.
version: 1.0.1
metadata:
  openclaw:
    requires:
      env:
        - PILOTERR_API_KEY
      bins:
        - curl
    primaryEnv: PILOTERR_API_KEY
    envVars:
      - name: PILOTERR_API_KEY
        required: true
        description: Piloterr API key, created at https://app.piloterr.com. Piloterr is a paid API and each call spends credits.
    homepage: https://www.piloterr.com
---

# Public market data with Piloterr

Piloterr turns public pages from business directories, job boards, marketplaces and property portals into JSON. This skill covers companies, jobs, products and property. For general web search or reading a page, use the agent's `web_search` and `web_fetch` tools instead.

## Calling the API

Every endpoint is a GET on `https://api.piloterr.com` with the key in the `x-api-key` header. Most take one `query` parameter: a keyword, a domain, an id or a full page URL, depending on the endpoint. Pass it with `--data-urlencode`:

```bash
curl -sS -G "https://api.piloterr.com/v2/company" \
  -H "x-api-key: $PILOTERR_API_KEY" \
  --data-urlencode "query=stripe.com"
```

### Companies

| The user wants | Endpoint | `query` | Credits |
| --- | --- | --- | --- |
| Firmographics, location, socials, tech of a company | `/v2/company` | domain, such as `stripe.com` | 100 |
| Funding and investors | `/v2/crunchbase/company/info` | company name or Crunchbase URL; or `domain=` for a reverse lookup | 200 |
| Customer reviews score | `/v2/trustpilot/company/info` | domain or Trustpilot review URL | 100 |
| Employer profile and ratings | `/v2/glassdoor/company/info` | Glassdoor URL or employer id | 200 |
| Software product reviews and pricing | `/v2/g2/product/info` | G2 slug or URL, such as `postman` | 200 |
| Technologies a website runs on | `/v2/website/technology` | URL with `https://` | 100 |

### Jobs

| The user wants | Endpoint | Parameters | Credits |
| --- | --- | --- | --- |
| Listings across job boards | `/v2/google/jobs` | `query` keyword | 100 |
| Indeed listings (fr.indeed.com by default) | `/v2/indeed/job/search` | `query` keyword or Indeed search URL, `page` | 200 |
| Glassdoor listings | `/v2/glassdoor/job/search` | `query` keyword or Glassdoor search URL, `page`, `remote` | 200 |

### Products

| The user wants | Endpoint | Parameters | Credits |
| --- | --- | --- | --- |
| Search Amazon | `/v2/amazon/search` | `query` keyword, `domain` (`com`, `fr`, `de`, `co.uk`...), `page` | 100 |
| One Amazon product | `/v2/amazon/product` | `query` ASIN, `domain` | 100 |
| Search eBay | `/v2/ebay/search` | `query` keyword or eBay search URL, `page` | 300 |
| Walmart search results | `/v2/walmart/search` | `query` full walmart.com search URL | 200 |
| One Walmart product | `/v2/walmart/product` | `query` walmart.com `/ip/` URL | 200 |

### Real estate

| Portal | Endpoints (search, listing) | `query` | Credits |
| --- | --- | --- | --- |
| Zillow (US) | `/v2/zillow/search`, `/v2/zillow/property` | Zillow search or homedetails URL | 300 |
| Realtor.com (US) | `/v2/realtor/search`, `/v2/realtor/property` | Realtor.com search or property URL | 200 |
| Rightmove (UK) | `/v2/rightmove/search`, `/v2/rightmove/property` | UK place name or Rightmove URL | 200 |
| Idealista (Spain, idealista.com) | `/v2/idealista/search`, `/v2/idealista/property` | Idealista search or property URL | 300 |
| SeLoger (FR) | `/v2/seloger/search`, `/v2/seloger/property` | SeLoger search or property URL | 200 |
| Leboncoin (FR) | `/v2/leboncoin/search`, `/v2/leboncoin/ad` | Leboncoin search or ad URL | 100 |

Most property portals need a search URL rather than a keyword: build it on the portal with the user's filters, or ask the user to paste one.

Check the remaining credits with `GET /v2/usage`.

## Rules

- Calls cost 100 to 300 credits, as listed. Say so before a run of several calls or before paging further, and stop at the first page unless the user asks for more.
- Read the key only from `PILOTERR_API_KEY`. Never print it, write it to a file, or put it in a URL.
- Report only what the response contains, with the source URL. Do not invent prices, salaries, funding amounts or property details.
- This skill is for companies, listings and products. Do not use it to build profiles of private individuals or to collect personal contact details.
- On `401`, ask the user to check `PILOTERR_API_KEY`. On a credits error, point to https://app.piloterr.com. On `429`, wait a few seconds and retry once.
