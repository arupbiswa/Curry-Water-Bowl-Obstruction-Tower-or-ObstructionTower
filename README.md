# The Curry & Water-Bowl Obstruction Tower (Lean 4)

> **Research Stance:** This project is an open-minded investigation into the structural boundary between tractable global shortcuts ($\mathrm{P} = \mathrm{NP}$) and unbreakable combinatorial obstructions ($\mathrm{P} \neq \mathrm{NP}$)—formalizing minimal, machine-checked witnesses in Lean 4 to test where solver intuition succeeds and where it breaks.

A machine-checked collection of finite structural witnesses in **Lean 4 (core only, zero `Mathlib`, zero `sorry`)** illustrating six fundamental obstruction mechanisms that defeat bounded-local, symmetry-blind, or decomposition-based SAT/CSP solvers.

## Overview of Verified Gates

| Gate | Lean Namespace | Solver Trap | Machine-Checked Property |
| :--- | :--- | :--- | :--- |
| **#1** | `Gate01` | **Hidden Coupling** | Identical surface signatures (`Σ(I_even) = Σ(I_odd)`) with opposite global satisfiability. |
| **#2** | `Gate02` | **Local Innocence vs. Global Collision** | Every 2-clause subset is satisfiable, yet the full 3-cycle XOR system is unsatisfiable. |
| **#3** | `Gate03` | **High Connectivity / No Bottleneck** | Complete graph $K_4$ admits no 1- or 2-vertex separator to decompose variables. |
| **#4** | `Gate04` | **Symmetry Blindness** | $S_3$-invariant pigeonhole predicate (3 items, 2 states) has zero solutions. |
| **#5** | `Gate05` | **Needle in a Haystack** | Unique satisfying recipe in `Bool⁴` with 15/16 indistinguishable flat rejections. |
| **#6** | `Gate06` | **Joint Tseitin Obstruction on $K_4$** | Fuses Gates #2 & #3: every 3-vertex marginal is SAT on $K_4$, yet globally UNSAT. |

## Instant Verification (Zero Install)

Every module depends **only on Lean 4 core** (`v4.38.0-rc2`) and requires no external libraries.
1. Open [live.lean-lang.org](https://lean-lang.org).
2. Paste `ObstructionTower.lean` into the editor.
3. Confirm `All Messages: No messages.` (zero `sorry`, zero custom axioms).

## Scope & Rigor Note

Each theorem in this repository machine-checks a **concrete finite structural witness** over small boolean domains (`Bool³` through `Bool⁶`). These modules formalize exact finite obstruction mechanisms (local consistency without global satisfiability, separator-free coupling, symmetry invariance) and do **not** claim to settle $\mathrm{P}$ vs. $\mathrm{NP}$.
