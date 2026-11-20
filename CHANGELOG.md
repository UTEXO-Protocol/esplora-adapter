# Changelog

All notable changes to this project are documented here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Added

- First release, moved out of rgb-node-api. An Esplora REST facade over an
  Electrum server such as electrs, so browsers can use electrs over HTTP.
- Esplora routes: blocks, block-height, tx (status, hex, raw, merkle-proof,
  outspend), `POST /tx`, address and scripthash txs and utxo with paging,
  fee-estimates, health.
- Electrum connection pool, in-memory tx cache, block `tx_count` by probing.
- Public safeguards: per-IP rate limit, concurrency cap, request timeout,
  CORS origin setting.
- Config from TOML, overridable with `ESPLORA_<FIELD>` env vars.
- Wallet e2e test (`just e2e`) through rgb-node-api, the adapter and electrs.
- Dockerfile and GitHub workflow (check, image build).

### Known limits

- Most `/block/:hash/*` routes return 501.
- Block `size` and `weight` are 0.
- Address stats are not implemented.
