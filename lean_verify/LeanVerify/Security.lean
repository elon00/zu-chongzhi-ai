import LeanVerify.Invariants
namespace LeanVerify
theorem zu_chongzhi_ai_curve_price_nonzero (supply : Nat) :
    zu_chongzhi_aiCurvePrice supply > 0 := by
  unfold zu_chongzhi_aiCurvePrice zu_chongzhi_aiInitialPrice
  omega

theorem zu_chongzhi_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : zu_chongzhi_aiDisburse st caller amt = none := by
  simp [zu_chongzhi_aiDisburse, hAuth]

theorem zu_chongzhi_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : zu_chongzhi_aiDisburse st caller amt = none := by
  unfold zu_chongzhi_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
