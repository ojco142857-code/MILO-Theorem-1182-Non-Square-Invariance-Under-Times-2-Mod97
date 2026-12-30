import Teorema1182No2MulNsq97

namespace Teorema1182No2MulNsq97Verificado

open CuadradosMagicos3x3.Nivel3.Seccion8_83

/-- Teorema #1182 (`no_2_mul_nsq_97`): `¬ IsSquare n → ¬ IsSquare (2 * n)` en `ZMod 97`. -/
theorem teorema_1182_no_2_mul_nsq_97 (n : ZMod 97) (h : ¬ IsSquare n) :
    ¬ IsSquare ((2 : ZMod 97) * n) :=
  no_2_mul_nsq_97 n h

/-- Motor 1: caracterización explícita de `2` como residuo cuadrático mod `97`:
    `14^2 = 2`, `83^2 = 2` y `7^2 * 2 = 1` en `ZMod 97` (`97 % 8 = 1`). -/
theorem motor1_raiz_cuadrada_de_dos_mod97 :
    97 % 8 = 1 ∧ (14 : ZMod 97) * 14 = 2 ∧ (83 : ZMod 97) * 83 = 2 ∧
    (14 : ZMod 97) * 7 = 1 ∧ (7 : ZMod 97) * 7 * 2 = 1 := by
  decide

/-- Motor 2: equivalencia bicondicional exacta `IsSquare (2 * n) ↔ IsSquare n` en `ZMod 97`. -/
theorem motor2_equivalencia_bicondicional_mod97 (n : ZMod 97) :
    IsSquare ((2 : ZMod 97) * n) ↔ IsSquare n := by
  constructor
  · intro h2
    by_contra hnsq
    exact teorema_1182_no_2_mul_nsq_97 n hnsq h2
  · rintro ⟨x, rfl⟩
    refine ⟨(14 : ZMod 97) * x, ?_⟩
    have h14 : (14 : ZMod 97) * 14 = 2 := by decide
    calc
      (2 : ZMod 97) * (x * x) = ((14 : ZMod 97) * 14) * (x * x) := by rw [h14]
      _ = (14 * x) * (14 * x) := by ring

/-- Motor 3: contraste con primos `p ≡ 5 (mod 8)` (`p = 61`): `2` NO es cuadrado mod `61` (`2^30 = -1 ≠ 1`),
    donde multiplicar por `2` invierte el carácter cuadrático. -/
theorem motor3_contraste_mod61 :
    61 % 8 = 5 ∧ (2 : ZMod 61) ^ 30 = -1 ∧ (2 : ZMod 61) ^ 30 ≠ 1 := by
  decide

/-- Motor 4: testigo explícito de no residuo en `ZMod 97` (`n = 5`): `5^48 = -1`, `(2*5)^48 = 10^48 = -1`. -/
theorem motor4_testigo_no_residuo_n5 :
    (5 : ZMod 97) ^ 48 = -1 ∧ (10 : ZMod 97) ^ 48 = -1 ∧ (2 : ZMod 97) ^ 48 = 1 := by
  decide

/-- Teorema Maestro #1182. -/
theorem teorema_maestro_1182 :
    (∀ n : ZMod 97, ¬ IsSquare n → ¬ IsSquare ((2 : ZMod 97) * n)) ∧
    (∀ n : ZMod 97, IsSquare ((2 : ZMod 97) * n) ↔ IsSquare n) ∧
    ((14 : ZMod 97) * 14 = 2 ∧ (7 : ZMod 97) * 7 * 2 = 1) ∧
    ((5 : ZMod 97) ^ 48 = -1 ∧ (10 : ZMod 97) ^ 48 = -1) :=
  ⟨teorema_1182_no_2_mul_nsq_97, motor2_equivalencia_bicondicional_mod97,
   ⟨motor1_raiz_cuadrada_de_dos_mod97.2.1, motor1_raiz_cuadrada_de_dos_mod97.2.2.2.2⟩,
   ⟨motor4_testigo_no_residuo_n5.1, motor4_testigo_no_residuo_n5.2.1⟩⟩

#print axioms teorema_1182_no_2_mul_nsq_97
#print axioms motor1_raiz_cuadrada_de_dos_mod97
#print axioms motor2_equivalencia_bicondicional_mod97
#print axioms motor3_contraste_mod61
#print axioms motor4_testigo_no_residuo_n5
#print axioms teorema_maestro_1182

end Teorema1182No2MulNsq97Verificado
