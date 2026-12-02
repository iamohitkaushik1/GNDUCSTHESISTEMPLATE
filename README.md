# GNDU PhD Thesis LaTeX Template (v1.0)

A clean, modular LaTeX thesis template powered by `gnduthesis.cls` for the **Department of Computer Science, Guru Nanak Dev University, Amritsar** (easily customizable for any department or degree).

---

## Quick Start on Overleaf

1. Upload the entire **`GNDU_Thesis_Template 1.0`** folder (or zip its contents and upload via *New Project → Upload Project*).
2. Open **Menu** (top-left) → set **Compiler** to **XeLaTeX** (recommended; `pdfLaTeX` is also supported automatically as a fallback).
3. Open `main.tex` and replace the placeholder metadata tags at the top (`\title`, `\author`, `\supervisor`, `\supervisordesignation`, `\date`, and optional `\cosupervisor`).
4. Click **Recompile**.

---

## Local Compilation (TeXstudio / Command Line)

```bash
xelatex main.tex
bibtex main
xelatex main.tex
xelatex main.tex
```

> **TeXstudio Tip:** Copy `gnduthesis.cwl` into `%APPDATA%\texstudio\completion\user\gnduthesis.cwl` (Windows) or `~/.config/texstudio/completion/user/gnduthesis.cwl` (Linux/macOS) so TeXstudio recognizes all custom `gnduthesis` commands and environments.

---

## Project Structure

```text
GNDU_Thesis_Template 1.0/
├── gnduthesis.cls              # Document class (fonts, margins, headers, front/backmatter)
├── gnduthesis.cwl              # Optional TeXstudio autocomplete/syntax file
├── main.tex                    # Master file (set metadata tags & include chapters)
├── references.bib              # BibTeX bibliography database
├── README.md                   # Documentation
│
├── frontmatter/                # Preliminary Pages
│   ├── title.tex               # Calls \maketitle (auto-populated from main.tex tags)
│   ├── certificate.tex         # Calls \makecertificate
│   ├── declaration.tex         # Calls \makedeclaration
│   ├── acknowledgements.tex    # Acknowledgements environment
│   ├── abstract.tex            # Abstract environment
│   ├── list_of_tables.tex      # Auto-generated boxed List of Tables (\listoftables)
│   ├── list_of_figures.tex     # Auto-generated boxed List of Figures (\listoffigures)
│   ├── algorithms.tex          # Auto-generated boxed List of Algorithms (\listofalgorithms)
│   └── abbreviations.tex       # Auto-generated List of Abbreviations (\listofabbreviations)
│
├── chapters/                   # Thesis Chapters
│   ├── chapter1.tex            # Chapter 1: Introduction
│   ├── chapter2.tex            # Chapter 2: Literature Review
│   ├── chapter3.tex            # Chapter 3: Proposed Methodology
│   ├── chapter4.tex            # Chapter 4: Results and Discussion
│   └── chapter5.tex            # Chapter 5: Conclusions and Future Scope
│
├── backmatter/                 # Post-Chapter Content
│   ├── appendix.tex            # Appendix (\appendixchapter)
│   └── publications.tex        # List of Publications (publications environment)
│
└── figures/                    # Figures & Diagrams
    └── sample_figure.pdf       # Generic placeholder diagram
```

---

## Citation Style Option

- **Author-Year (`apalike`, default):** `\documentclass{gnduthesis}` — use `\citep{key}` or `\citet{key}`.
- **Numeric (`[1]`, `plain`):** `\documentclass[numeric]{gnduthesis}` — use `\cite{key}`.

---

## Automatic Abbreviations from Chapters

Tag abbreviations directly where you introduce them in any chapter, and `frontmatter/abbreviations.tex` (`\listofabbreviations`) will collect, deduplicate, and alphabetically sort them automatically across compilations:

- `\abbr{Pull Request}{PR}` → prints `Pull Request (PR)` and adds `PR` → `Pull Request`.
- `\abbr[Socio-Technical Systems]{Socio-technical systems}{STS}` → prints `Socio-technical systems (STS)` and uses the capitalized form in the list.
- `\abbr*{CHAOSS}{Community Health Analytics in Open Source Software}` → prints `CHAOSS (Community Health Analytics in Open Source Software)` and adds `CHAOSS`.
- `OSS\addabbrev{OSS}{Open Source Software}` → registers an acronym silently without changing surrounding text.
