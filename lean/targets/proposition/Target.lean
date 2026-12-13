import Mathlib

/-- All partitions of n with at most the given number of parts. -/
def partitionsWithLengthBound : ℕ → ℕ → Finset (Multiset ℕ)
  | 0, n => if n = 0 then {0} else ∅
  | length + 1, n =>
      if n = 0 then {0}
      else
        (Finset.Icc 1 n).biUnion fun part =>
          (partitionsWithLengthBound length (n - part)).image
            (fun parts => part ::ₘ parts)

/-- Each positive part uses at least one unit of weight. -/
def ordinaryPartitions (n : ℕ) : Finset (Multiset ℕ) :=
  partitionsWithLengthBound n n

/-- Equal products occur with their full multiplicity in each image partition. -/
def elementarySymmetricPartition (k : ℕ) (parts : Multiset ℕ) : Multiset ℕ :=
  (Multiset.powersetCard k parts).map (fun selection => selection.prod)

/-- Equal output partitions give one member of the set image. -/
def elementarySymmetricImage (k n : ℕ) : Finset (Multiset ℕ) :=
  ((ordinaryPartitions n).filter (fun parts => k ≤ parts.card)).image
    (elementarySymmetricPartition k)

def totalPartMultiplicity (p : ℕ) (partitions : Finset (Multiset ℕ)) : ℤ :=
  Finset.sum partitions (fun parts => (parts.count p : ℤ))

def iteratedForwardDifference : ℕ → (ℕ → ℤ) → ℕ → ℤ
  | 0, f, n => f n
  | order + 1, f, n =>
      iteratedForwardDifference order f (n + 1) - iteratedForwardDifference order f n

def wishpool_target_prop : Prop :=
  ∀ (n k p : ℕ), 2 ≤ k → (p = 1 ∨ Nat.Prime p) →
    iteratedForwardDifference (k - 1)
      (fun j => totalPartMultiplicity p (elementarySymmetricImage k j)) n =
    totalPartMultiplicity p (ordinaryPartitions n)
