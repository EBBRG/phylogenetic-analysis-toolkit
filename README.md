# PhyloTool: Phylogenetic Analysis Pipeline

### An Automated Reference-Guided Phylogenetic Analysis Pipeline (MUSCLE · trimAl · Gblocks · IQ-TREE2)
<div align="justify">

            
PhyloTool is a fully automated, reference-guided phylogenetic analysis pipeline for **gene-family / probe-based sequence analysis**. Given a set of candidate sequences, the pipeline aligns them against a curated reference set through **eight iterative MUSCLE + trimAl refinement rounds**, concatenates reference and candidate alignments, applies **Gblocks** gap/divergence filtering, and infers the final phylogeny with **IQ-TREE2** (ModelFinder + bootstrap) — all from a single command.

Developed and maintained by the **Evo Biology and Bioinformatics Research Group (EBBRG)**, University of Agriculture Faisalabad.

---

![Pipeline overview](docs/figure.jpg)





## Table of Contents

- [Features](#features)
- [Pipeline Overview](#pipeline-overview)
- [Installation](#installation)
- [Usage](#usage)
- [Inputs & Outputs](#inputs--outputs)
- [Dependencies](#dependencies)
- [Repository Structure](#repository-structure)
- [Citation](#citation)
- [License](#license)
- [Contact](#contact)

---

## Features

- **Fully automated** — one command runs the entire reference-guided analysis
- **Reference-guided design** — candidate sequences are aligned and refined against a curated reference set (e.g. core R probes)
- **Iterative refinement** — 8 progressive MUSCLE super5 alignment + trimAl trimming rounds with staged stringency (`-resoverlap` 0.70 → 0.55, `-seqoverlap` 50 → 65) for progressively cleaner alignments
- **Length-aware filtering** — awk-based removal of sequences ≤ 3 amino acids after gap stripping
- **Gblocks filtering** — conserved-block selection with automatic half-sequence block parameters
- **Robust phylogenetics** — IQ-TREE2 with automatic model selection (`-nt AUTO`)
- **Sequence-header sanitisation** — automatic name cleanup (`|*|` → `_`, truncation at first space)
- **High-throughput** — multithreaded MUSCLE (default 56 threads)

---

## Pipeline Overview

```
Candidate FASTA (input.fa) + Reference set (core_R_probes)
            │
            ▼
  Step 0  Header formatting + name sanitisation
            │
            ▼
  Steps 2–8  Iterative refinement loop (8 rounds):
            MUSCLE super5 alignment
              → trimAl trimming (staged stringency)
              → length-aware filtering (awk)
            │
            ▼
  Step 6  Concatenate trimmed references + final candidates
            │
            ▼
  Final MSA  MUSCLE re-alignment of the concatenated set
            │
            ▼
  Gblocks  conserved-block filtering (t=p, auto half-block params)
            │
            ▼
  IQ-TREE2  phylogenetic inference (ModelFinder, -nt AUTO)
            │
            ▼
  Final tree + HTML alignment reports
```

---

## Installation

### Requirements

- **MUSCLE** (v5, `-super5`)
- **trimAl**
- **Gblocks**
- **IQ-TREE2**
- Standard Unix tools (`sed`, `awk`, `cat`, `ln`)

### Clone

```bash
git clone https://github.com/EBBRG/phylogenetic-analysis-toolkit.git
cd phylogenetic-analysis-toolkit
chmod +x phylogenetic_analysis_pipeline.sh
```

---

## Usage

```bash
bash phylogenetic_analysis_pipeline.sh <input.fa>
```

The pipeline reads your candidate FASTA file, aligns it against the curated reference set, and produces the final alignment and tree.

> **Note:** the reference sequence file (`core_R_probes_new_unique.fa`) is expected at `~/tools/core_R_probes_new_unique.fa` by default — update the path in the script for your reference set.

---

## Inputs & Outputs

**Input:** candidate protein/nucleotide FASTA (`.fa`).

**Outputs (prefixed with the input basename):**

| Output | Description |
|---|---|
| `*_formatted.fa` | Sanitised/renamed sequences |
| `*_RefAndcandidates.fa` | Reference + candidate concatenation |
| `*_N_candidate_and_probes.fa.aln*` | Iterative alignment/trimming intermediates (8 rounds) |
| `*_final_refcandidate_and_probes.fa.aln` | Final reference–candidate alignment |
| `*_final_last_MSA.fa` | Gblocks-filtered final alignment |
| `*_final_last_MSA.fa.treefile` | IQ-TREE2 inferred phylogeny |
| `*_outputN.html` | trimAl HTML alignment reports |

---

## Dependencies

| Tool | Purpose |
|---|---|
| MUSCLE (v5) | Iterative `-super5` multiple sequence alignment |
| trimAl | Alignment trimming (staged stringency) |
| Gblocks | Conserved-block / gap filtering |
| IQ-TREE2 | Model-selection + phylogenetic inference |
| sed / awk | Header sanitisation + length filtering |

---

## Repository Structure

```
phylogenetic-analysis-toolkit/
│
├── phylogenetic_analysis_pipeline.sh   # The full pipeline (single file)
├── LICENSE
└── README.md
```

---

## Citation

If you use this pipeline in your research, please cite the EBBRG group and link to this repository:

> Evo Biology and Bioinformatics Research Group (EBBRG). *PhyloTool: Automated Reference-Guided Phylogenetic Analysis Pipeline.* University of Agriculture Faisalabad. https://github.com/EBBRG/phylogenetic-analysis-toolkit

---

## License

Released under the **MIT License**. See `LICENSE`.

---

## Contact

**Evo Biology and Bioinformatics Research Group (EBBRG)**
University of Agriculture Faisalabad, Pakistan

For questions, bug reports, or feature requests, please use the GitHub issue tracker.

</div>
