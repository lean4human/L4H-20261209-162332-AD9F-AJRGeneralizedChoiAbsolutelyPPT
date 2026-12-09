-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Entanglement.AbsolutePPT.GeneralizedChoiNonDetection

open Matrix
open scoped ComplexOrder
open D5.S3.Quantum.Dynamics.KickedIsingNegativityRefutation (partialTranspose)

theorem wishpool_solution : wishpool_target_prop := by
  intro b c hb hc hnonzero hregion ρ hpos htrace happt
  refine D5.S3.Quantum.Entanglement.AbsolutePPT.GeneralizedChoiNonDetection.result
    b c hb hc hnonzero hregion ρ hpos htrace ?_
  intro U
  let conjugated := U.val * ρ * U.valᴴ
  change (partialTranspose conjugated).PosSemidef
  have htranspose : partialTranspose conjugated = AJRChoi.partialTranspose conjugated := by
    ext ⟨i, k⟩ ⟨j, l⟩ <;> rfl
  rw [htranspose]
  exact happt U
