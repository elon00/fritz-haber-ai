import LeanVerify.Correctness
namespace LeanVerify
def fritz_haber_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (fritz_haber_aiDisburse fritz_haber_aiInitReserve 7 200).isSome = true := by decide
example : fritz_haber_aiDisburse fritz_haber_aiInitReserve 9 200 = none := by decide
example : fritz_haber_aiDisburse fritz_haber_aiInitReserve 7 600 = none := by decide
end LeanVerify
