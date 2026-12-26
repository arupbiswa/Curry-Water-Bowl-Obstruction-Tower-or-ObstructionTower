# The Curry & Water-Bowl Obstruction Tower (Lean 4)

A machine-checked collection of finite structural witnesses in **Lean 4 (core only, zero `Mathlib`, zero `sorry`)** illustrating six fundamental obstruction mechanisms that defeat bounded-local, symmetry-blind, or decomposition-based SAT/CSP solvers.

## Overview of Verified Gates

| Gate | Lean Namespace | Solver Trap | Machine-Checked Property |
| :--- | :--- | :--- | :--- |
| **#1** | `Gate01` | **Hidden Coupling** | Identical surface signatures (\(\Sigma(I_{\text{even}}) = \Sigma(I_{\text{odd}})\)) with opposite global satisfiability. |
| **#2** | `Gate02` | **Local Innocence vs. Global Collision** | Every 2-clause subset is satisfiable, yet the full 3-cycle XOR system is unsatisfiable. |
| **#3** | `Gate03` | **High Connectivity / No Bottleneck** | Complete graph K₄ admits no 1- or 2-vertex separator to decompose variables. |
| **#4** | `Gate04` | **Symmetry Blindness** | S₃-invariant pigeonhole predicate (3 items, 2 states) has zero solutions. |
| **#5** | `Gate05` | **Needle in a Haystack** | Unique satisfying recipe in \(\mathrm{Bool}^4\) with 15/16 indistinguishable flat rejections. |
| **#6** | `Gate06` | **Joint Tseitin Obstruction on K₄** | Fuses Gates #2 & #3: every 3-vertex marginal is SAT on K₄, yet globally UNSAT. |

## Instant Verification (Zero Install)

Every module depends **only on Lean 4 core** (`v4.38.0-rc2`) and requires no external libraries.
1. Open [live.lean-lang.org](https://lean-lang.org).
2. Paste any file from `Gates/` (or `ObstructionTower.lean`) into the editor.
3. Confirm `All Messages: No messages.` (zero `sorry`, zero custom axioms).

## Repository Structure

```text
├── Gates/
│   ├── Gate01.lean   # Hidden Coupling
│   ├── Gate02.lean   # Local Innocence vs. Global Collision
│   ├── Gate03.lean   # High Connectivity (K4)
│   ├── Gate04.lean   # Symmetry Blindness (S3 Pigeonhole)
│   ├── Gate05.lean   # Needle in a Haystack
│   └── Gate06.lean   # Joint Tseitin Obstruction on K4
├── paper/
│   ├── main.tex      # Master LaTeX document
│   └── gate01.tex .. gate06.tex
└── README.md
```

## Scope & Rigor Note

Each theorem in this repository machine-checks a **concrete finite structural witness** over small boolean domains ($\mathrm{Bool}^3$ through $\mathrm{Bool}^6$). These modules formalize exact finite obstruction mechanisms (local consistency without global satisfiability, separator-free coupling, symmetry invariance) and do **not** claim an asymptotic separation such as $\mathrm{P} \neq \mathrm{NP}$.
