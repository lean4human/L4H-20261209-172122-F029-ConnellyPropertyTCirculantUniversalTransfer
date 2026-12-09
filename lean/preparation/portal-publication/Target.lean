import Mathlib

open Matrix
open scoped ComplexOrder MatrixOrder Matrix.Norms.L2Operator

/-- Property T requires every nonzero adjacency entry to have modulus one. -/
def ConnellyPropertyT.PropertyT {ι : Type*} (A : Matrix ι ι ℂ) : Prop :=
  ∀ j k, A j k ≠ 0 → ‖A j k‖ = 1

/-- Every ordered pair of vertices admits a real time with perfect state transfer. -/
noncomputable def ConnellyPropertyT.UPST {ι : Type*} [Fintype ι] [DecidableEq ι]
    (A : Matrix ι ι ℂ) : Prop :=
  letI : NormedAddCommGroup (Matrix ι ι ℂ) := Matrix.instL2OpNormedAddCommGroup
  letI : NormedSpace ℂ (Matrix ι ι ℂ) := Matrix.instL2OpNormedSpace
  letI : NormedRing (Matrix ι ι ℂ) := Matrix.instL2OpNormedRing
  letI : NormedAlgebra ℂ (Matrix ι ι ℂ) := Matrix.instL2OpNormedAlgebra
  ∀ u v, ∃ t : ℝ, ‖(NormedSpace.exp (t • ((-Complex.I) • A))) v u‖ = 1

/-- Switching means intertwining the adjacency matrices by a monomial matrix. -/
def ConnellyPropertyT.SwitchingEquivalent {ι κ : Type*}
    [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
    (A : Matrix ι ι ℂ) (B : Matrix κ κ ℂ) : Prop :=
  ∃ (σ : κ ≃ ι) (d : ι → ℂ), (∀ i, d i ≠ 0) ∧
    (σ.toPEquiv.toMatrix : Matrix κ ι ℂ) * diagonal d * A =
      B * ((σ.toPEquiv.toMatrix : Matrix κ ι ℂ) * diagonal d)

/-- The transpose implements the paper's first-row convention a(k - j). -/
noncomputable def ConnellyPropertyT.K2 : Matrix (ZMod 2) (ZMod 2) ℂ :=
  (circulant (![0, 1] : ZMod 2 → ℂ))ᵀ

noncomputable def ConnellyPropertyT.orientedTriangle : Matrix (ZMod 3) (ZMod 3) ℂ :=
  (circulant (![0, -Complex.I, Complex.I] : ZMod 3 → ℂ))ᵀ

/-- Conjecture 1 (arXiv:1701.04145v2, p. 15), with the two examples in the introduction. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) [NeZero n], 2 ≤ n → ∀ a : ZMod n → ℂ, a 0 = 0 → (circulant a)ᵀ.IsHermitian →
    ConnellyPropertyT.PropertyT (circulant a)ᵀ → ConnellyPropertyT.UPST (circulant a)ᵀ →
    ConnellyPropertyT.SwitchingEquivalent (circulant a)ᵀ ConnellyPropertyT.K2 ∨
      ConnellyPropertyT.SwitchingEquivalent (circulant a)ᵀ ConnellyPropertyT.orientedTriangle
