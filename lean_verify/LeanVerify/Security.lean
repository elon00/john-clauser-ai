import LeanVerify.Invariants
namespace LeanVerify
theorem john_clauser_ai_curve_price_nonzero (supply : Nat) :
    john_clauser_aiCurvePrice supply > 0 := by
  unfold john_clauser_aiCurvePrice john_clauser_aiInitialPrice
  omega

theorem john_clauser_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : john_clauser_aiDisburse st caller amt = none := by
  simp [john_clauser_aiDisburse, hAuth]

theorem john_clauser_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : john_clauser_aiDisburse st caller amt = none := by
  unfold john_clauser_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
