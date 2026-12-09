import Mathlib

open Matrix
open scoped ComplexOrder

/- The map and block action are adapted from TrureTuring (Apache-2.0),
   D5/S3/Quantum/Entanglement/AbsolutePPT/GeneralizedChoiNonDetection.lean
   at 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5. -/

/-- The normalized generalized Choi map of arXiv:1405.5853v3, §5.3. -/
noncomputable def AJRChoi.map (b c : ℝ) (X : Matrix (Fin 3) (Fin 3) ℂ) :
    Matrix (Fin 3) (Fin 3) ℂ :=
  let a := 2 - b - c
  (1/2 : ℝ) • !![(a : ℂ)*X 0 0 + (b : ℂ)*X 1 1 + (c : ℂ)*X 2 2, -X 0 1, -X 0 2;
    -X 1 0, (c : ℂ)*X 0 0 + (a : ℂ)*X 1 1 + (b : ℂ)*X 2 2, -X 1 2;
    -X 2 0, -X 2 1, (b : ℂ)*X 0 0 + (c : ℂ)*X 1 1 + (a : ℂ)*X 2 2]

/-- Apply a matrix map to the second tensor factor. -/
def AJRChoi.idTensor (Φ : Matrix (Fin 3) (Fin 3) ℂ → Matrix (Fin 3) (Fin 3) ℂ)
    (ρ : Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ) :
    Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ :=
  fun p q => Φ (fun k l => ρ (p.1, k) (q.1, l)) p.2 q.2

/-- Transpose the second tensor factor in the standard product basis. -/
def AJRChoi.partialTranspose (ρ : Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ) :
    Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ :=
  fun p q => ρ (p.1, q.2) (q.1, p.2)

/-- The second-factor partial transpose is positive after every global unitary. -/
def AJRChoi.appt (ρ : Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ) : Prop :=
  ∀ U : Matrix.unitaryGroup (Fin 3 × Fin 3) ℂ,
    (AJRChoi.partialTranspose (U.val * ρ * U.valᴴ)).PosSemidef

/-- Generalized Choi maps do not detect entanglement in absolutely PPT qutrit pairs. -/
def wishpool_target_prop : Prop :=
  ∀ b c : ℝ, 0 ≤ b → 0 ≤ c → (b, c) ≠ (0, 0) →
    (b + c ≤ 1 ∨ (b + c - 1)^2 ≤ b*c) →
    ∀ ρ : Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ,
      ρ.PosSemidef → ρ.trace = 1 → AJRChoi.appt ρ →
        (AJRChoi.idTensor (AJRChoi.map b c) ρ).PosSemidef
