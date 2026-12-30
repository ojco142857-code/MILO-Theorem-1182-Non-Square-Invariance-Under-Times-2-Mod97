import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring

/-!
# Teorema #1182 de MILO (`no_2_mul_nsq_97`)
Extracto puro de `FORMAL_N3/EscaleraSuperiorYMod289_61_8_83.lean` (líneas 70–82).
-/

namespace CuadradosMagicos3x3.Nivel3.Seccion8_83

/-- Teorema #1182 de MILO (`no_2_mul_nsq_97`): en `ZMod 97`, si `¬ IsSquare n` entonces `¬ IsSquare (2 * n)`. -/
theorem no_2_mul_nsq_97 (n : ZMod 97) (h : ¬ IsSquare n) :
    ¬ IsSquare ((2 : ZMod 97) * n) := by
  rintro ⟨y, hy⟩
  apply h
  refine ⟨(7 : ZMod 97) * y, ?_⟩
  have h49 : (7 : ZMod 97) * 7 * 2 = 1 := by decide
  calc
    n = 1 * n := (one_mul n).symm
    _ = ((7 : ZMod 97) * 7 * 2) * n := by rw [h49]
    _ = (7 : ZMod 97) * 7 * ((2 : ZMod 97) * n) := by ring
    _ = (7 : ZMod 97) * 7 * (y * y) := by rw [hy]
    _ = (7 * y) * (7 * y) := by ring

end CuadradosMagicos3x3.Nivel3.Seccion8_83
