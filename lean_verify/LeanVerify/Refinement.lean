import LeanVerify.Correctness
namespace LeanVerify
def zu_chongzhi_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (zu_chongzhi_aiDisburse zu_chongzhi_aiInitReserve 7 200).isSome = true := by decide
example : zu_chongzhi_aiDisburse zu_chongzhi_aiInitReserve 9 200 = none := by decide
example : zu_chongzhi_aiDisburse zu_chongzhi_aiInitReserve 7 600 = none := by decide
end LeanVerify
