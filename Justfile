set windows-shell := ["bash", "-uc"]

# Run format and static analysis tools without building the extension.
lint:
    cargo fmt --check
    uv run --locked --only-dev ruff format --check python tests
    uv run --locked --only-dev ruff check python tests

type:
    uv run --locked --only-dev ty check python tests

format:
    cargo fmt
    uv run --locked --only-dev ruff check --fix python tests
    uv run --locked --only-dev ruff format python tests

test:
    uv run --locked --no-editable python -m unittest discover -s tests

cov:
    uv run --locked --no-editable coverage run --source=x2md -m unittest discover -s tests
    uv run --locked --no-editable coverage report -m

build:
    uv run --locked --only-dev maturin build --locked --release --sdist --out dist

# Use the Rust package version that maturin writes into the distribution metadata.
version:
    @cargo metadata --locked --no-deps --format-version 1 | python -c "import json, sys; print(json.load(sys.stdin)['packages'][0]['version'])"

changelog:
    uv run --locked --only-dev towncrier build --draft --version "$(just version)"

release-notes:
    uv run --locked --only-dev towncrier build --yes --version "$(just version)"
