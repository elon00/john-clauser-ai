import LeanVerify.Transitions
namespace LeanVerify
def john_clauser_aiCurvePrice (supply : Nat) : Nat :=
  john_clauser_aiInitialPrice + john_clauser_aiSlope * supply
end LeanVerify
