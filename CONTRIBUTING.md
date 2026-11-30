# Contributing

Use plain English for issues, commits, documentation and comments. Follow the
[code of conduct](CODE_OF_CONDUCT.md) and [architecture](ARCHITECTURE.md).
Keep commits, issues, pull requests and reviews free of attribution footers.

## Issues and changes

Search existing issues first. Use the [issue template](.github/ISSUE_TEMPLATE/issue.md)
to give one problem, its impact and a way to verify the result. For conversion
bugs supply the input format, a small shareable sample and the expected and
actual Markdown. Report vulnerabilities through [SECURITY.md](SECURITY.md).

Select one of `bug`, `feature`, `maintenance`, `docs` or `question`. Add `ci` for
developer tooling or `good first issue` for a small self-contained task.
Dependabot uses dependency labels.

Branch from `main`. Use the issue number as the branch name, or a short
descriptive name for work without an issue. Keep the commit message to a single
line with an action, for example `#12: preserve reader cancellation`. Omit the
number for untracked work.

## Development

Install stable Rust with rustfmt and Clippy, uv and just. Run these commands
from the repository root.

| Command | Purpose |
| --- | --- |
| `just format` | Format Python and Rust and apply Ruff fixes |
| `just lint type` | Check formatting, Python lint and types |
| `cargo clippy --locked --all-targets -- -D warnings` | Check the native extension |
| `just test` | Test the installed package |
| `just cov` | Report coverage of Python code |
| `just build` | Build a release wheel and source archive |
| `just changelog` | Preview release notes |

Test through the public API. Cover lifetime, error propagation or partial output
when a boundary change affects them. Update stubs, docs and tests with API
changes. CI builds from the sdist and tests the installed wheels on Linux,
macOS and Windows. Dependabot groups monthly updates to Cargo, uv and Actions.

## Pull requests and reviews

Use the [PR template](.github/pull_request_template.md). Start a draft, then
mark it ready and request a maintainer review. Link a completed issue with
`Closes #<number>`. For issue work, use `#<number>: <action>` as the PR title.
Explain breaking changes and migration. Request review again after addressing findings.

Put code findings on the affected lines. Give the consequence and a concrete
fix. Mark optional findings with `Nit:` or `Question:`. Summarize blocking
findings and checks in the review body. Keep unrelated follow-up work in a
separate issue.

## Documentation and release notes

Keep the quick start in the README, usage in [docs/python.md](docs/python.md)
and implementation rules in [ARCHITECTURE.md](ARCHITECTURE.md). Record
significant decisions with their reasons in `docs/decisions/`. Keep drafts and
private research in the ignored `.local/` directory.

Add a user-facing changelog fragment in `changelog.d/` for observable changes.
Use `<issue>.<type>.md`, or `+<name>.<type>.md` without an issue. Types are
`added`, `changed`, `deprecated`, `removed`, `fixed` and `security`. Towncrier
assembles [CHANGELOG.md](CHANGELOG.md) during the release.

## Releases

1. Set the wrapper version in Cargo.toml. Refresh Cargo.lock and uv.lock, add a
   changelog fragment and merge to main. Review bundled notices when Cargo
   dependencies change. The wrapper license is in LICENSE, the engine's notice
   is in licenses/x2md.txt and other Rust notices are in licenses/third-party.txt.
2. Run **Release** from main. It renders the changelog, builds an sdist, builds
   platform wheels from that archive and tests each wheel. After all checks
   pass it records provenance, commits the changelog, tags the commit and
   attaches the tested archives to a GitHub Release. If main moved, restart
   on the new head. For a transient failure use **Re-run failed jobs**.
3. Before the first upload, register a [pending trusted publisher](https://docs.pypi.org/trusted-publishers/creating-a-project-through-oidc/)
   on PyPI for project `x2md`, owner `deyna256`, repository `x2md-py`,
   workflow `publish.yml` and environment `pypi`.
4. Run **Publish** from main and enter the release tag, for example `v0.1.0`.
   It checks the release assets and attestations and uploads the existing
   archives using GitHub OIDC. The workflow uses the GitHub environment `pypi`.
