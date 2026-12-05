import LeanVerify.Correctness
namespace LeanVerify
def coalprovenance_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (coalprovenance_aiExecute coalprovenance_aiInitNode 101 5 true).isSome = true := by decide
example : coalprovenance_aiExecute coalprovenance_aiInitNode 101 5 false = none := by decide
example : coalprovenance_aiExecute { coalprovenance_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
