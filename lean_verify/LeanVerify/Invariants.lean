import LeanVerify.Transitions
namespace LeanVerify
def fritz_haber_aiCurvePrice (supply : Nat) : Nat :=
  fritz_haber_aiInitialPrice + fritz_haber_aiSlope * supply
end LeanVerify
