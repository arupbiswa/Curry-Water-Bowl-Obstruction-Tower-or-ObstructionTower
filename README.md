# The Curry & Water-Bowl Obstruction Tower (Lean 4)

> **What This Repository Is:** A machine-checked diagnostic toolkit in **Lean 4 core (zero `Mathlib`, zero `sorry`)** for understanding *why* obvious solver heuristics fail and *why* simple structural patterns do not yield a $\mathrm{P} \neq \mathrm{NP}$ separation. **The Gates** identify local-deception patterns; **the Barriers** prove why those patterns fail to separate complexity classes. This is an educational and diagnostic formalization—not an attempted proof of $\mathrm{P}$ vs. $\mathrm{NP}$.

## Part I: Local-Deception Gates (`Gate01`–`Gate07`)

| Gate | Lean Namespace | Local-Deception Pattern | Machine-Checked Property |
| :--- | :--- | :--- | :--- |
| **#1** | `Gate01` | **Hidden Coupling** | Identical surface signatures (`Σ(I_even) = Σ(I_odd)`) with opposite global satisfiability. |
| **#2** | `Gate02` | **Local Innocence vs. Global Collision** | Every 2-clause subset is satisfiable, yet the full 3-cycle XOR system is unsatisfiable. |
| **#3** | `Gate03` | **High Connectivity / No Bottleneck** | Complete graph $K_4$ admits no 1- or 2-vertex separator to decompose variables. |
| **#4** | `Gate04` | **Symmetry Blindness** | $S_3$-invariant pigeonhole predicate (3 items, 2 states) has zero solutions. |
| **#5** | `Gate05` | **Needle in a Haystack** | Unique satisfying recipe in `Bool⁴` with 15/16 indistinguishable flat rejections. |
| **#6** | `Gate06` | **Joint Tseitin Obstruction on $K_4$** | Fuses Gates #2 & #3: every 3-vertex marginal is SAT on $K_4$, yet globally UNSAT. |
| **#7** | `Gate07` | **Infinite Parity Scaling ($\forall n$)** | Inductive proof that every odd-length cycle (`2k+3`) is SAT when any edge is dropped, yet globally UNSAT. |

## Part II: Complexity Barriers & Algorithmic Escapes (`Barrier01`)

| Barrier | Lean Namespace | Why It Blocks a $\mathrm{P} \neq \mathrm{NP}$ Separation | Machine-Checked Property |
| :--- | :--- | :--- | :--- |
| **#1** | `Barrier01` | **Boolean Algebra Kills Degree Rulers & Parity Telescoping** | Proves $x^2 = x$ (`x && x = x`, collapsing Boolean polynomials to multilinear form) and $n$-step XOR telescoping ($\bigoplus (a_i \oplus a_{i+1}) = a_0 \oplus a_n$, showing parity chains sit in $\mathrm{P}$). |

## Instant Verification (Zero Install)

Every module depends **only on Lean 4 core** (`v4.38.0-rc2`) and requires no external libraries.
1. Open [live.lean-lang.org](https://lean-lang.org).
2. Paste `ObstructionTower.lean` into the editor.
3. Confirm `All Messages: No messages.` (zero `sorry`, zero custom axioms).

## Acknowledgments
Conceptual framework and diagnostic structure co-authored with **DeepSeek**; Lean 4 formalization, verification, and repository curation by **Arup Biswas** (`@arupbiswa`).
