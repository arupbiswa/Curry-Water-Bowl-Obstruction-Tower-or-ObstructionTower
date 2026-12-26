/-!
The Curry & Water-Bowl Obstruction Tower (Gates #1–#6)
Machine-checked finite structural witnesses in Lean 4 core (zero Mathlib, zero sorry).
-/

namespace Gate01
inductive Spice | A | B | C deriving DecidableEq, Repr
abbrev Recipe := Spice → Bool
def EqRule (x y : Bool) : Bool := x == y
def OppRule (x y : Bool) : Bool := x != y

def I_even (α : Recipe) : Bool :=
  EqRule (α Spice.A) (α Spice.B) && EqRule (α Spice.B) (α Spice.C) && EqRule (α Spice.C) (α Spice.A)

def I_odd (α : Recipe) : Bool :=
  OppRule (α Spice.A) (α Spice.B) && OppRule (α Spice.B) (α Spice.C) && OppRule (α Spice.C) (α Spice.A)

abbrev SurfaceProfile := Nat × Nat × Bool × Bool × Bool
def profile_even : SurfaceProfile := (3, 3, true, true, true)
def profile_odd  : SurfaceProfile := (3, 3, true, true, true)

theorem same_surface : profile_even = profile_odd := rfl
def all_true : Recipe := fun _ => true
theorem even_is_sat : ∃ α, I_even α = true := ⟨all_true, by decide⟩

theorem odd_is_unsat : ¬ ∃ α, I_odd α = true := by
  intro ⟨α, h⟩;
  cases ha : α Spice.A <;> cases hb : α Spice.B <;> cases hc : α Spice.C <;>
    simp_all [I_odd, OppRule]

theorem gate01_witness :
    (profile_even = profile_odd) ∧ (∃ α, I_even α = true) ∧ (¬ ∃ α, I_odd α = true) :=
  ⟨same_surface, even_is_sat, odd_is_unsat⟩
end Gate01

namespace Gate02
inductive Spice | A | B | C deriving DecidableEq, Repr
abbrev Recipe := Spice → Bool
def Opp (x y : Bool) : Bool := x != y
def C1 (α : Recipe) : Bool := Opp (α Spice.A) (α Spice.B)
def C2 (α : Recipe) : Bool := Opp (α Spice.B) (α Spice.C)
def C3 (α : Recipe) : Bool := Opp (α Spice.C) (α Spice.A)

def w12 : Recipe | Spice.A => true | Spice.B => false | Spice.C => true
def w23 : Recipe | Spice.A => false | Spice.B => false | Spice.C => true
def w13 : Recipe | Spice.A => true | Spice.B => false | Spice.C => false

theorem pair12_satisfiable : C1 w12 = true ∧ C2 w12 = true := by decide
theorem pair23_satisfiable : C2 w23 = true ∧ C3 w23 = true := by decide
theorem pair13_satisfiable : C1 w13 = true ∧ C3 w13 = true := by decide

theorem triangle_obstruction :
    ∀ α : Recipe, ¬ (C1 α = true ∧ C2 α = true ∧ C3 α = true) := by
  intro α h;
  cases ha : α Spice.A <;> cases hb : α Spice.B <;> cases hc : α Spice.C <;>
    simp_all [C1, C2, C3, Opp]

theorem globally_unsatisfiable :
    ¬ ∃ α : Recipe, C1 α = true ∧ C2 α = true ∧ C3 α = true := by
  intro ⟨α, h⟩;
  exact triangle_obstruction α h

theorem gate02_witness :
    (∃ α, C1 α = true ∧ C2 α = true) ∧ (∃ α, C2 α = true ∧ C3 α = true) ∧
    (∃ α, C1 α = true ∧ C3 α = true) ∧ ¬ ∃ α, C1 α = true ∧ C2 α = true ∧ C3 α = true :=
  ⟨⟨w12, pair12_satisfiable⟩, ⟨w23, pair23_satisfiable⟩, ⟨w13, pair13_satisfiable⟩, globally_unsatisfiable⟩
end Gate02

namespace Gate03
inductive Spice | A | B | C | D deriving DecidableEq, Repr
def coupled (u v : Spice) : Bool := u != v
def allSpices : List Spice := [Spice.A, Spice.B, Spice.C, Spice.D]
def remaining (S : List Spice) : List Spice := allSpices.filter (fun x => !S.contains x)
def disconnects (S : List Spice) : Bool :=
  let rem := remaining S;
  rem.any (fun u => rem.any (fun v => (u != v) && !(coupled u v)))

theorem no_1_separator : ∀ s1 : Spice, disconnects [s1] = false := by intro s1; cases s1 <;> decide
theorem no_2_separator : ∀ s1 s2 : Spice, disconnects [s1, s2] = false := by intro s1 s2; cases s1 <;> cases s2 <;> decide

theorem gate03_witness :
    (∀ s1 : Spice, disconnects [s1] = false) ∧ (∀ s1 s2 : Spice, disconnects [s1, s2] = false) :=
  ⟨no_1_separator, no_2_separator⟩
end Gate03

namespace Gate04
inductive Spice | A | B | C deriving DecidableEq, Repr
abbrev Assignment := Spice → Bool
def AllDistinct (α : Assignment) : Bool :=
  (α Spice.A != α Spice.B) && (α Spice.B != α Spice.C) && (α Spice.A != α Spice.C)

def swapAB : Spice → Spice | Spice.A => Spice.B | Spice.B => Spice.A | Spice.C => Spice.C
def cycleABC : Spice → Spice | Spice.A => Spice.B | Spice.B => Spice.C | Spice.C => Spice.A

theorem swap_invariant : ∀ α : Assignment, AllDistinct (fun s => α (swapAB s)) = AllDistinct α := by
  intro α; cases ha : α Spice.A <;> cases hb : α Spice.B <;> cases hc : α Spice.C <;> simp_all [AllDistinct, swapAB]

theorem cycle_invariant : ∀ α : Assignment, AllDistinct (fun s => α (cycleABC s)) = AllDistinct α := by
  intro α; cases ha : α Spice.A <;> cases hb : α Spice.B <;> cases hc : α Spice.C <;> simp_all [AllDistinct, cycleABC]

theorem pigeonhole_unsat : ¬ ∃ α : Assignment, AllDistinct α = true := by
  intro ⟨α, h⟩; cases ha : α Spice.A <;> cases hb : α Spice.B <;> cases hc : α Spice.C <;> simp_all [AllDistinct]

theorem gate04_witness :
    (∀ α : Assignment, AllDistinct (fun s => α (swapAB s)) = AllDistinct α) ∧
    (∀ α : Assignment, AllDistinct (fun s => α (cycleABC s)) = AllDistinct α) ∧
    (¬ ∃ α : Assignment, AllDistinct α = true) :=
  ⟨swap_invariant, cycle_invariant, pigeonhole_unsat⟩
end Gate04

namespace Gate05
inductive Spice | A | B | C | D deriving DecidableEq, Repr
abbrev Recipe := Spice → Bool
def secret : Recipe | Spice.A => true | Spice.B => false | Spice.C => true | Spice.D => false
def Opens (α : Recipe) : Bool :=
  (α Spice.A == true) && (α Spice.B == false) && (α Spice.C == true) && (α Spice.D == false)

theorem secret_opens : Opens secret = true := by decide
theorem unique_needle : ∀ α : Recipe, Opens α = true → ∀ s : Spice, α s = secret s := by
  intro α h s;
  cases ha : α Spice.A <;> cases hb : α Spice.B <;> cases hc : α Spice.C <;> cases hd : α Spice.D <;>
    cases s <;> simp_all [Opens, secret]

def allRecipes : List (Bool × Bool × Bool × Bool) :=
  [true, false].flatMap fun a => [true, false].flatMap fun b =>
  [true, false].flatMap fun c => [true, false].map fun d => (a, b, c, d)

theorem haystack_count :
    (allRecipes.filter (fun t => t == (true, false, true, false))).length = 1 ∧
    (allRecipes.filter (fun t => t != (true, false, true, false))).length = 15 := by decide

theorem gate05_witness :
    (Opens secret = true) ∧ (∀ α : Recipe, Opens α = true → ∀ s : Spice, α s = secret s) ∧
    ((allRecipes.filter (fun t => t != (true, false, true, false))).length = 15) :=
  ⟨secret_opens, unique_needle, haystack_count.2⟩
end Gate05

namespace Gate06
def xor3 (x y z : Bool) : Bool := (x != y) != z
abbrev EdgeAssign := Bool × Bool × Bool × Bool × Bool × Bool
def VA (e : EdgeAssign) : Bool := match e with | (ab, ac, ad, _, _, _) => xor3 ab ac ad == true
def VB (e : EdgeAssign) : Bool := match e with | (ab, _, _, bc, bd, _) => xor3 ab bc bd == false
def VC (e : EdgeAssign) : Bool := match e with | (_, ac, _, bc, _, cd) => xor3 ac bc cd == false
def VD (e : EdgeAssign) : Bool := match e with | (_, _, ad, _, bd, cd) => xor3 ad bd cd == false

def wABC : EdgeAssign := (false, false, true, false, false, false)
def wABD : EdgeAssign := (false, true, false, false, false, false)
def wACD : EdgeAssign := (true, false, false, false, false, false)
def wBCD : EdgeAssign := (false, false, false, false, false, false)

theorem local_3_sat :
    (VA wABC = true ∧ VB wABC = true ∧ VC wABC = true) ∧
    (VA wABD = true ∧ VB wABD = true ∧ VD wABD = true) ∧
    (VA wACD = true ∧ VC wACD = true ∧ VD wACD = true) ∧
    (VB wBCD = true ∧ VC wBCD = true ∧ VD wBCD = true) := by decide

theorem global_tseitin_unsat :
    ∀ e : EdgeAssign, ¬ (VA e = true ∧ VB e = true ∧ VC e = true ∧ VD e = true) := by
  intro ⟨ab, ac, ad, bc, bd, cd⟩ h;
  cases ab <;> cases ac <;> cases ad <;> cases bc <;> cases bd <;> cases cd <;>
    simp_all [VA, VB, VC, VD, xor3]

theorem gate06_witness :
    ((VA wABC = true ∧ VB wABC = true ∧ VC wABC = true) ∧
     (VA wABD = true ∧ VB wABD = true ∧ VD wABD = true) ∧
     (VA wACD = true ∧ VC wACD = true ∧ VD wACD = true) ∧
     (VB wBCD = true ∧ VC wBCD = true ∧ VD wBCD = true)) ∧
    (∀ e : EdgeAssign, ¬ (VA e = true ∧ VB e = true ∧ VC e = true ∧ VD e = true)) :=
  ⟨local_3_sat, global_tseitin_unsat⟩
end Gate06
