# Concurrent Order Matching Engine (OCaml starter)

A small starter project for demonstrating:
- basic OCaml data modeling
- pattern matching
- modules
- a simple order book
- a lightweight concurrent simulation using OCaml 5 effects

## What this shows

This project simulates a tiny exchange:
- traders submit buy/sell orders
- the matching engine matches by **price** and then **time priority**
- unmatched orders remain on the order book

The concurrency here is intentionally lightweight and educational.
It uses custom effects to model:
- `Fork` for spawning trader tasks
- `Yield` for cooperative scheduling
- `Submit` for sending an order into the engine

## Files

- `lib/types.ml` — core order and trade types
- `lib/order_book.ml` — sorted buy/sell books
- `lib/matcher.ml` — matching logic
- `lib/scheduler.ml` — tiny effect-based scheduler
- `lib/trader.ml` — scripted traders for demo data
- `bin/main.ml` — entry point

## Build and run

You will need a recent OCaml 5 toolchain and dune.

```bash
opam switch create 5.4.0
opam install dune utop ocaml-lsp-server

dune exec matching-engine
```

## Why this is useful on a resume

It lets you say you built:
- a functional order book
- a price/time priority matching engine
- a concurrent simulation using effect-based scheduling

That is much more interesting than a generic syntax demo.

## Where OxCaml fits

OxCaml is a fast-moving extension/compiler line used for performance-oriented OCaml work, and Jane Street also publishes `handled_effect`, which describes itself as a typed algebraic effects API for OxCaml. The code in this starter repo is written to be understandable as plain OCaml 5 first, but it is structured so you can talk about how you would evolve it with OxCaml:

- replace the untyped effect handling surface with typed effect interfaces
- make the scheduler and submit path effect-safe
- benchmark the OxCaml version against the plain OCaml 5 version

That gives you a strong interview story even if your first public repo starts with standard OCaml 5.

## Good next upgrades

1. Add market orders
2. Add cancel/replace order support
3. Add tests for matching edge cases
4. Add random trader generation
5. Add benchmarks
6. Add a second implementation using OxCaml-specific typed handlers

## Notes

This is starter code, not a production exchange.
It favors readability over completeness.
