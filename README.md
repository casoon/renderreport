# @casoon/renderreport

[![CI](https://github.com/casoon/renderreport/actions/workflows/ci.yml/badge.svg)](https://github.com/casoon/renderreport/actions/workflows/ci.yml)
[![Crates.io](https://img.shields.io/crates/v/renderreport.svg)](https://crates.io/crates/renderreport)
[![Documentation](https://docs.rs/renderreport/badge.svg)](https://docs.rs/renderreport)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Rust Version](https://img.shields.io/badge/rust-1.92%2B-blue.svg)](https://www.rust-lang.org)

> ⚠️ **Early Development Stage** - This project is in active early development. APIs may change, and some features are still being implemented and optimized.

Multi-page PDF reports from components and data, rendered by Typst as an embedded engine.

The input is data (JSON or Rust structs), not Typst. A report is a list of components such as key figures, findings, tables, charts and running text; themes and template packs set how it looks. For invoices, quotes and letters with a fixed layout see [What it is for](#what-it-is-for).

<p align="center">
  <img src="https://raw.githubusercontent.com/casoon/renderreport/main/examples/terminal/render.svg" width="528" height="188" alt="Terminal: renderreport render health-check.json -o health-check.pdf prints Written 35217 bytes to health-check.pdf; renderreport list-components | tail -1 prints 80 component(s).">
</p>

**Website, docs and examples:** [casoon.github.io/renderreport](https://casoon.github.io/renderreport/)

## Features

- **80 components** — score cards, findings, tables, charts, timelines, pricing cards, barcodes
  and more, each with a Rust builder and a JSON form.
- **Validation** — `renderreport validate` checks a JSON request without rendering and names each
  problem with its path; `renderreport schema` prints the JSON Schema of a request or of one component.
- **Template and data** — a request with `{{ }}` placeholders, `for` and `if` renders with a
  different JSON or CSV data file on every run.
- **Reports from files** — `renderreport from` builds a report from Markdown, CSV, Lighthouse,
  SARIF or JUnit files.
- **Theme tokens** — colours, fonts, spacing and page layout as named tokens, merged per request.
- **Template packs** — page templates, components, themes and assets in a folder.
- **PDF, PNG and SVG** — whole report as PDF/UA-1 tagged PDF, or single pages as images.
- **Embedded Typst** — no Typst CLI; the engine compiles the PDFs as a library.
- **CLI, Rust and Wasm** — render from JSON on the command line, from Rust, or in a
  Cloudflare Worker.
- **Playground** — edit a request and see the pages in the browser, at
  [casoon.github.io/renderreport/playground](https://casoon.github.io/renderreport/playground/).

## What it is for

renderreport is for reports of several pages that are assembled from components: key figures,
findings, tables, charts, running text. Examples are a usage report, a code analysis, a monthly
traffic report or a status report. A single page such as a certificate, a school report or a flyer
also works, since it uses the same components and page format; there is just one page of them.

It is not for business documents with a fixed layout. Use
[typst-business-templates](https://github.com/casoon/typst-business-templates) for invoices,
quotes and letters, where you write the layout in Typst. Use
[lightweight-pdf](https://github.com/casoon/lightweight-pdf) when the PDF must be small and start
fast and Typst is too heavy; it writes PDFs without Typst.

## Quick Start

```rust
use renderreport::prelude::*;

fn main() -> renderreport::Result<()> {
    let engine = Engine::new()?;

    let report = engine
        .report("default")
        .title("My Report")
        .add_component(ScoreCard::new("Quality", 95))
        .add_component(Finding::new(
            "Issue Found",
            Severity::Medium,
            "Description of the issue"
        ))
        .build();

    let pdf = engine.render_pdf(&report)?;
    std::fs::write("report.pdf", pdf)?;
    Ok(())
}
```

## Installation

### Library

Add to your `Cargo.toml`:

```toml
[dependencies]
renderreport = "0.7"
```

### CLI

On macOS (Apple Silicon) or Linux (x64 and arm64):

```sh
curl --proto '=https' --tlsv1.2 -LsSf https://github.com/casoon/renderreport/releases/latest/download/renderreport-installer.sh | sh
```

On Windows (x64 and arm64), in PowerShell:

```powershell
powershell -ExecutionPolicy Bypass -c "irm https://github.com/casoon/renderreport/releases/latest/download/renderreport-installer.ps1 | iex"
```

Both installers verify the SHA-256 checksum and put `renderreport` into `~/.local/bin`, adding
that directory to `PATH` if it is missing. Set `RENDERREPORT_UNMANAGED_INSTALL=<dir>` to install
into another directory without touching `PATH`. To pin a release, replace `latest/download` with
`download/vX.Y.Z`. `npm install @casoon/renderreport` gets the same binary.

Official binaries come only from the GitHub releases of `casoon/renderreport` — built there by
the release workflow, never on a developer machine. Each release lists the SHA-256 of every file
in `sha256.sum` and carries signed build provenance. To verify a download by hand:

```sh
shasum -a 256 -c renderreport-aarch64-apple-darwin.tar.gz.sha256
gh attestation verify renderreport-aarch64-apple-darwin.tar.gz --repo casoon/renderreport
```

## Documentation

The [documentation](https://casoon.github.io/renderreport/) covers everything beyond the
quick start:

- [Installation](https://casoon.github.io/renderreport/docs/getting-started/installation/) — library, CLI binaries, npm
- [Components](https://casoon.github.io/renderreport/docs/concepts/components/) — all components, categories and page-break hints
- [Themes and tokens](https://casoon.github.io/renderreport/docs/concepts/themes/)
- [The CLI and JSON](https://casoon.github.io/renderreport/docs/guides/json-and-cli/)
- [Render request](https://casoon.github.io/renderreport/docs/reference/render-request/)
- [Template packs](https://casoon.github.io/renderreport/docs/guides/packs/)
- [Report patterns](https://casoon.github.io/renderreport/docs/guides/patterns/)
- [The generated Typst source](https://casoon.github.io/renderreport/docs/guides/typst-source/)
- [Wasm and Cloudflare Workers](https://casoon.github.io/renderreport/docs/guides/wasm/)
- [Library API](https://casoon.github.io/renderreport/docs/reference/library/) — full API on [docs.rs](https://docs.rs/renderreport)

Contributing: [CONTRIBUTING.md](CONTRIBUTING.md). Changes: [CHANGELOG.md](CHANGELOG.md).

## Author

Built and maintained by [Jörn Seidel](https://www.casoon.de/joern-seidel/) ([CASOON](https://www.casoon.de/)). Background and design decisions are described in an article on Insights (in German): [PDF-Berichte programmatisch erzeugen: Warum der renderreport-Ansatz funktioniert](https://insights.casoon.de/artikel/pdf-berichte-programmatisch-renderreport-typst/).

## License

MIT
