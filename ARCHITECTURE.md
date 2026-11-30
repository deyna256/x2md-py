# Architecture

The Python package exposes the data types and six conversion entry points of
the published Rust crate. Cargo.lock records the exact engine and dependencies
used to build the extension.

| Location | Responsibility |
| --- | --- |
| `python/x2md/__init__.py` | Public enums, dataclasses and conversions between Python objects and native tuples |
| `python/x2md/_native.pyi` | Type signatures for the private compiled extension |
| `src/lib.rs` | Convert input, own the native iterator, release the GIL during conversion and translate errors |
| `src/streams.rs` | Bridge Python binary readers and writers and scope the borrowed PNG reader to its callback |
| `tests/` | Exercise the public API and inspect installed distribution metadata |

## Invariants

- Each document is converted by the Rust engine. Batch conversion requests one input at a time.
- A chunk carries the exact Markdown and diagnostics supplied by Rust, including an empty chunk.
- The iterator owns its input through the last access. Python's cyclic collector can see references to user-provided readers.
- Writers can accept a prefix. The caller owns flushing and cleanup after a partial write.
- A borrowed PNG reader is valid on the calling thread during its callback.
- The Python package version comes from Cargo.toml. All platform wheels for a release are built from the same source distribution.

See the [binding decision](docs/decisions/0001-python-bindings.md) and [public API](docs/python.md).
