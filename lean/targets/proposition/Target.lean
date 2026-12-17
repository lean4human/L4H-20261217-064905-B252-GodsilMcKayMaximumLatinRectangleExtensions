import Mathlib

/-- A labelled array with no repeated entry in a row or in a column. -/
def GodsilMcKay.LatinRectangle (t w : ℕ) :=
  { R : Fin t → Fin w → Fin w //
    (∀ i, Function.Injective (R i)) ∧ (∀ j, Function.Injective (fun i => R i j)) }

/-- Count the labelled rows that can be appended to the given rectangle. -/
noncomputable def GodsilMcKay.extensionCount {t w : ℕ}
    (R : GodsilMcKay.LatinRectangle t w) : ℕ :=
  Nat.card { row : Fin w → Fin w //
    Function.Injective row ∧ ∀ (i : Fin t) (c : Fin w), row c ≠ R.val i c }

/-- The column-symbol incidence graph is a disjoint union of complete bipartite blocks. -/
def GodsilMcKay.hasBlockGraph {t n : ℕ}
    (R : GodsilMcKay.LatinRectangle t (t * n)) : Prop :=
  ∃ (columns symbols : Fin (t * n) ≃ (Fin n × Fin t)),
    ∀ (c s : Fin (t * n)),
      (∃ i : Fin t, R.val i c = s) ↔ (columns c).1 = (symbols s).1

/-- Godsil and McKay (1990), Conjecture D. -/
def wishpool_target_prop : Prop :=
  ∀ (t n : ℕ), 0 < t → 0 < n →
    ∀ R : GodsilMcKay.LatinRectangle t (t * n),
      (∀ S : GodsilMcKay.LatinRectangle t (t * n),
        GodsilMcKay.extensionCount S ≤ GodsilMcKay.extensionCount R) ↔
        GodsilMcKay.hasBlockGraph R
