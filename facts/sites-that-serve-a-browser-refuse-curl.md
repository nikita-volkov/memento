---
tags: [audit, urls]
settled: 2026-12-08
---

# Sites that serve a browser refuse curl

## Rationale

The URL check of the audit asks as curl does, and some sites refuse a client that is not a browser. On 2026-12-08 the script reported 13 URLs in plutus and 12 were alive on a re-check:

- three pages of publishers answered 403 to curl — one of them answered 200 to a request that names a browser;
- six were the pages of a private repository's test runs, which answer 404 to a client that is not signed in;
- the rest were endpoints that never answer a plain request — a WebSocket address (400), a push endpoint (405) — and two addresses a fact abbreviates with an ellipsis.

The playbook's re-check by hand is what tells these from the dead. A request that names a browser would remove some of them before the hand has to.

## Evidence

2026-12-08, `curl -sS -o /dev/null -w '%{http_code}' -L <address>`. Each address was asked over HTTPS; they are written here without their scheme, because written whole the URL check would ask them again and read these same answers as their death.

- `www.bybit.com/en/fee/futures` — `403` as curl; `200` with `-A 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.0 Safari/605.1.15'`.
- `doi.org/10.17863/CAM.51324` — `403` to both agents, and registered: DataCite's API answers `findable` for it, titled "The flash crash: high-frequency trading in an electronic market".
- `papers.ssrn.com/sol3/papers.cfm?abstract_id=1686004` — `403` to curl, to the browser's agent, and to a fetch tool.
- `ws.okx.com/ws/v5/public` — `400` to a request without the WebSocket upgrade.
- `prometheus-prod-58-prod-eu-central-0.grafana.net/api/prom/push` — `405` to GET and to HEAD.
- `github.com/nikita-volkov/plutus/actions/runs/42882458197` — `404` to curl; `completed/success`, `probe-loki-url`, 2026-11-10 through `gh api`.
