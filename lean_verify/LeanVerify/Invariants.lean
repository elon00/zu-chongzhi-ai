import LeanVerify.Transitions
namespace LeanVerify
def zu_chongzhi_aiCurvePrice (supply : Nat) : Nat :=
  zu_chongzhi_aiInitialPrice + zu_chongzhi_aiSlope * supply
end LeanVerify
