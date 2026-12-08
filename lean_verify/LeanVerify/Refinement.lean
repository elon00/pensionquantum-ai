import LeanVerify.Correctness
namespace LeanVerify
def pensionquantum_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (pensionquantum_aiExecute pensionquantum_aiInitNode 101 5 true).isSome = true := by decide
example : pensionquantum_aiExecute pensionquantum_aiInitNode 101 5 false = none := by decide
example : pensionquantum_aiExecute { pensionquantum_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
