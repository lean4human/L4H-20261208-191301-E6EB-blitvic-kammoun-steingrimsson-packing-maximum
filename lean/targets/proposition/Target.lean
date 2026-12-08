import Mathlib.Data.Fintype.Perm
import Mathlib.SetTheory.Cardinal.Finite

/-- The zero-based entry of a finite word, with a default for indices outside it. -/
def BKSPackingMaximum.entry {n : ℕ} (w : Fin n → Fin n) (i : ℕ) : ℕ :=
  (List.ofFn fun k => (w k).val).getD i 0

/-- Position a in the prescribed window t of a permutation of the required length. -/
def BKSPackingMaximum.windowIndex (K m j : ℕ) (t : Fin j) (a : Fin K) :
    Fin (K + (j - 1) * (K - m)) :=
  ⟨t.val * (K - m) + a.val, by
    have ht : t.val ≤ j - 1 := by omega
    have hm := Nat.mul_le_mul_right (K - m) ht
    omega⟩

/-- Agreement of strict comparisons at every prescribed start. Extra occurrences are allowed. -/
def BKSPackingMaximum.Packs {K : ℕ} (p : Fin K → Fin K) (m j : ℕ)
    (w : Fin (K + (j - 1) * (K - m)) → Fin (K + (j - 1) * (K - m))) : Prop :=
  ∀ t : Fin j, ∀ a b : Fin K,
    (w (windowIndex K m j t a) < w (windowIndex K m j t b) ↔ p a < p b)

/-- The actual permutations of the required length which satisfy the window comparisons. -/
def BKSPackingMaximum.SourcePacking {K : ℕ} (p : Fin K → Fin K) (m j : ℕ) :=
  {w : Equiv.Perm (Fin (K + (j - 1) * (K - m))) // Packs p m j w}

noncomputable def BKSPackingMaximum.count {K : ℕ} (p : Fin K → Fin K) (m j : ℕ) : ℕ :=
  Nat.card (SourcePacking p m j)

/-- A permutation pattern whose prefix and suffix of length m are order-isomorphic. -/
def BKSPackingMaximum.Admissible {K : ℕ} (p : Fin K → Fin K) (m : ℕ) : Prop :=
  Function.Injective p ∧
    ∀ a b : Fin m,
      (entry p a.val < entry p b.val ↔
        entry p (K - m + a.val) < entry p (K - m + b.val))

/-- In one-based ranks the prefix is 1, 3, …, 2m−1 and the suffix is 2, 4, …, 2m. -/
def BKSPackingMaximum.Prescribed {K : ℕ} (p : Fin K → Fin K) (m : ℕ) : Prop :=
  (∀ a : Fin m, entry p a.val = 2 * a.val) ∧
  (∀ a : Fin m, entry p (K - m + a.val) = 2 * a.val + 1)

/-- Blitvić–Kammoun–Steingrímsson Conjecture 7.1, arXiv:2610.29846v1, §7 item 4. -/
noncomputable def wishpool_target_prop : Prop :=
  ∀ K m j : ℕ, 2 ≤ K → 1 ≤ m → m < K → 2 * m ≤ K → 1 ≤ j →
    ∃ rho : Fin K → Fin K,
      BKSPackingMaximum.Admissible rho m ∧ BKSPackingMaximum.Prescribed rho m ∧
      ∀ pi : Fin K → Fin K, BKSPackingMaximum.Admissible pi m →
        BKSPackingMaximum.count pi m j ≤ BKSPackingMaximum.count rho m j
