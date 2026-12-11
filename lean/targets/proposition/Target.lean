import Mathlib

def wishpool_target_prop : Prop :=
  let phi : ℝ := Real.goldenRatio
  let canonical : ℕ → (ℤ →₀ ℕ) → Prop := fun N digits =>
    (∀ i : ℤ, digits i ≤ 1) ∧
    (∀ i : ℤ, digits i = 1 → digits (i + 1) = 0) ∧
    Finset.sum digits.support (fun i => (digits i : ℝ) * phi ^ i) = (N : ℝ)
  let occurrences : List Bool → Set ℤ := fun w =>
    {z | ∃ N : ℕ, z = (N : ℤ) ∧ 2 ≤ N ∧
      ∃ digits : ℤ →₀ ℕ, canonical N digits ∧
        ∀ j : Fin w.length, digits (-((j.val + 1 : ℕ) : ℤ)) = (if w.get j then 1 else 0)}
  let lucas : ℕ → ℕ := fun k =>
    (Nat.rec (motive := fun _ => ℕ × ℕ) (2, 1)
      (fun _ pair => (pair.2, pair.1 + pair.2)) k).1
  let fibonacciGap : ℕ → ℕ → ℕ → ℕ := fun a b n =>
    if (⌊((n + 2 : ℕ) : ℝ) * phi⌋ : ℤ) - ⌊((n + 1 : ℕ) : ℝ) * phi⌋ = 2
    then a else b
  let gap : Fin 3 → ℕ → ℕ → ℕ → ℕ := fun family a b n =>
    if family = 0 then fibonacciGap a b n
    else match n with
      | 0 => if family = 1 then b else a
      | k + 1 => fibonacciGap a b k
  let arm : Fin 3 → ℕ → ℕ → ℤ → Set ℤ := fun family a b first =>
    {z | ∃ n : ℕ,
      z = first + ((Finset.sum (Finset.range n) (fun j => gap family a b j) : ℕ) : ℤ)}
  ∀ w : List Bool, 0 < w.length → (occurrences w).Nonempty →
    ∃ aIndex bIndex : ℕ,
      let a := lucas aIndex
      let b := lucas bIndex
      (∃ (family : Fin 3) (first : ℤ), occurrences w = arm family a b first) ∨
      (∃ (families : Fin 3 → Fin 3) (firsts : Fin 3 → ℤ),
        occurrences w = {z | ∃ j : Fin 3, z ∈ arm (families j) a b (firsts j)})
