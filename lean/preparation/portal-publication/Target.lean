import Mathlib

open Classical

def wishpool_target_prop : Prop :=
  ∀ (r : ℕ) (n : Fin r → ℕ) (L : ℕ),
    StrictMono n → (∀ i, 0 < n i) → 0 < L → (∀ i, n i ∣ L) →
      let density := fun (a : Fin r → ℤ) =>
        (((Finset.range L).filter fun x =>
          ∃ i : Fin r, (x : ℤ) % (n i : ℤ) = a i % (n i : ℤ)).card : ℚ) / (L : ℚ)
      let vertices := (Finset.univ : Finset (Fin r))
      let pairs := (vertices.product vertices).filter fun ij => ij.1 < ij.2
      let coordinates := L.factorization.support.toList.flatMap fun p =>
        (List.range (L.factorization p)).map fun k => (p, k)
      let states := coordinates.foldl
        (fun (previous : Finset (Finset (Fin r × Fin r))) (coordinate : ℕ × ℕ) =>
          let active := fun (i : Fin r) => coordinate.1 ^ (coordinate.2 + 1) ∣ n i
          let labels := (Finset.univ : Finset (Fin r → Fin r)).filter fun label =>
            ∀ i : Fin r, active i → (label i).val < coordinate.1
          let separations := labels.image fun label =>
            pairs.filter fun ij => active ij.1 ∧ active ij.2 ∧ label ij.1 ≠ label ij.2
          previous.biUnion fun old => separations.image fun newlySeparated => old ∪ newlySeparated)
        {∅}
      let coveredCount := fun (state : Finset (Fin r × Fin r)) =>
        (vertices.powerset.filter fun S =>
          S.Nonempty ∧ ∀ ij ∈ state, ij.1 ∉ S ∨ ij.2 ∉ S).sum fun S =>
            (-1 : ℤ) ^ (S.card + 1) * ((L / S.lcm n : ℕ) : ℤ)
      let maxCoveredCount : ℕ := states.sup fun state => (coveredCount state).toNat
      let answer := (maxCoveredCount : ℚ) / (L : ℚ)
      (∀ a : Fin r → ℤ, density a ≤ answer) ∧
        ∃ a : Fin r → ℤ, density a = answer
