# LaTeX Templates

A curated collection of production-ready LaTeX templates for academic and scientific work — presentations, lab reports, formula sheets, posters, formal letters, and books. Designed for use at Universidad Distrital Francisco José de Caldas, but fully adaptable to any institution.

---

## Templates

### Presentations

| Template | Description |
|----------|-------------|
| `Beamer 01–04` | General-purpose presentation slides with serif fonts and bibliography support |
| `Conference Beamer/` | Custom-themed slides for academic conferences, based on the University of Udine Beamer theme. Includes institutional branding, TikZ figures, and PGFplots data visualizations |

### Reports & Papers

| Template | Description |
|----------|-------------|
| `APA Template` | APA-style academic report using the `report` document class with bibliography |
| `Lab Report 01` | Two-column bilingual lab report (EN/ES) with custom `replab.cls`, colored headers, and TColorbox highlights |
| `Lab Report 02` | Single-column bilingual report based on `UDarticle.cls` — clean and minimal |
| `Book Template` | Multi-chapter book layout using golden ratio typography and IEEE bibliography |

### Reference Sheets

| Template | Description |
|----------|-------------|
| `Calculus Sheet` | Compact multi-column formula sheet for calculus and trigonometry |
| `EM-QM Formula Sheet` | Ultra-dense reference sheet for Electromagnetism and Quantum Mechanics |

### Posters

| Template | Description |
|----------|-------------|
| `Poster Template` | General-purpose academic conference poster with custom `poster.cls` |
| `Poster FCMN` | Large-format (84 × 119 cm) institutional poster with FCMN branding, logos, and custom headers |

### Other

| Template | Description |
|----------|-------------|
| `Letter Template` | Formal letter using the `newlfm` class with signature support and Spanish localization |

---

## Features

- **Custom document classes** — `UDarticle.cls`, `replab.cls`, `poster.cls`, and a full custom Beamer theme
- **Bilingual support** — Abstract/Resumen structure in English and Spanish via `babel`
- **Advanced graphics** — TikZ diagrams, PGFplots data visualization, subcaptions, and embedded PDFs
- **Bibliography ready** — `biblatex` + Biber backend with IEEE and APA styles included
- **Institutional branding** — Faculty logos, color schemes, and header/footer PDFs for FCMN

---

## Prerequisites

- **TeX Live 2021+** or **MiKTeX** (local)
- **Overleaf** — Conference Beamer requires TeX Live 2021 (Legacy compiler setting)
- **Biber** — for bibliography compilation (`biblatex` backend)

---

## Usage

Each template is self-contained in its own folder. To use one:

1. Open the folder in your LaTeX editor or upload it to Overleaf
2. Edit `main.tex` (or `beamer.tex` for presentations)
3. Add your bibliography entries to the `.bib` file
4. Compile with `pdflatex` → `biber` → `pdflatex` × 2, or use `latexmk`:

```bash
cd "Lab Report 01"
latexmk -pdf -output-directory=build main.tex
```

---

## License

Conference Beamer templates are adapted from the [University of Udine Beamer Theme](https://www.overleaf.com/latex/templates/university-of-udine-informal-presentation/hsrgkfbnqjzm) and are licensed under [Creative Commons Attribution 4.0](https://creativecommons.org/licenses/by/4.0/). All other templates are original work.
