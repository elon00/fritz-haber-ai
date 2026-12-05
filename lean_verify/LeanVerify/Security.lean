import LeanVerify.Invariants
namespace LeanVerify
theorem fritz_haber_ai_curve_price_nonzero (supply : Nat) :
    fritz_haber_aiCurvePrice supply > 0 := by
  unfold fritz_haber_aiCurvePrice fritz_haber_aiInitialPrice
  omega

theorem fritz_haber_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : fritz_haber_aiDisburse st caller amt = none := by
  simp [fritz_haber_aiDisburse, hAuth]

theorem fritz_haber_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : fritz_haber_aiDisburse st caller amt = none := by
  unfold fritz_haber_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
