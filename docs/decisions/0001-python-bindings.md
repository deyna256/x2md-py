# Bind the Rust converter with PyO3

Status: Accepted

## Context

Python callers need the Rust crate's conversion results, streaming behaviour and
diagnostics. Reimplementing handlers would require keeping two converters in sync.

## Decision

Use the published x2md crate and a PyO3 extension built by maturin. Keep the
public import name `x2md` and build a CPython stable-ABI wheel per platform.

## Consequences

Python can hold a live Rust iterator and supply readers, writers and callbacks
in-process. This requires explicit ownership and GC integration at the language
boundary. Native wheels need platform-specific tests. A subprocess interface
would require a protocol for chunks, diagnostics and image callbacks.
