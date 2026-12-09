import Mathlib.Basic.Real.Basic
import Mathlib.Data.Set.Lattice.Indexed

/-- A bounded, real-valued T₀ quasi-metric on the carrier. -/
def AgyingiGaba86Target.BoundedT0 {X : Type} (dist : X → X → ℝ) : Prop :=
  (∀ x y, 0 ≤ dist x y) ∧
  (∀ x, dist x x = 0) ∧
  (∀ x y z, dist x z ≤ dist x y + dist y z) ∧
  (∀ x y, dist x y = 0 → dist y x = 0 → x = y) ∧
  ∃ bound : ℝ, ∀ x y, dist x y ≤ bound

/-- A double ball with forward radius r and backward radius s about the center c. -/
def AgyingiGaba86Target.DoubleBall {X : Type} (dist : X → X → ℝ) (c : X) (r s : ℝ) : Set X :=
  {z | dist c z ≤ r ∧ dist z c ≤ s}

/-- Every compatible family of double balls, including the empty family, has a common point. -/
def AgyingiGaba86Target.QHyperconvex {X : Type} (dist : X → X → ℝ) : Prop :=
  ∀ (J : Type) (c : J → X) (r s : J → ℝ),
    (∀ j, 0 ≤ r j) → (∀ j, 0 ≤ s j) → (∀ j k, dist (c j) (c k) ≤ r j + s k) →
    ∃ z : X, ∀ j, z ∈ AgyingiGaba86Target.DoubleBall dist (c j) (r j) (s j)

/-- The set is an intersection of ambient double balls with nonnegative radii. -/
def AgyingiGaba86Target.QAdmissible {X : Type} (dist : X → X → ℝ) (S : Set X) : Prop :=
  ∃ (J : Type) (c : J → X) (r s : J → ℝ),
    (∀ j, 0 ≤ r j) ∧ (∀ j, 0 ≤ s j) ∧
      S = ⋂ j, AgyingiGaba86Target.DoubleBall dist (c j) (r j) (s j)

/-- Suprema and infima are computed in the ambient lattice, also for the empty set. -/
def AgyingiGaba86Target.CompleteAmbientSublattice {X : Type} [CompleteLattice X]
    (S : Set X) : Prop :=
  ∀ A : Set X, A ⊆ S → sSup A ∈ S ∧ sInf A ∈ S

def AgyingiGaba86Target.Fixed {X : Type} (f : X → X) : Set X :=
  {x | f x = x}

/-- The implication asked about in the last paragraph of Agyingi–Gaba Problem 8.6.
An arbitrarily indexed ball family on a small carrier is represented by its set of
(center, forward radius, backward radius) triples. -/
def wishpool_target_prop : Prop :=
  ∀ (X : Type) [CompleteLattice X] (dist : X → X → ℝ),
    AgyingiGaba86Target.BoundedT0 dist →
    (∀ x y, dist x y = 0 ↔ x ≤ y) →
    AgyingiGaba86Target.QHyperconvex dist →
    ∀ f : X → X, (∀ x y, dist (f x) (f y) ≤ dist x y) →
      AgyingiGaba86Target.CompleteAmbientSublattice (AgyingiGaba86Target.Fixed f) →
      AgyingiGaba86Target.QAdmissible dist (AgyingiGaba86Target.Fixed f)
