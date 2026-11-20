run:
    cargo run -- -c esplora-adapter.toml.example

# Wallet flows through the adapter. Needs `just up` in rgb-node-api first.
e2e:
    tests/e2e.sh
