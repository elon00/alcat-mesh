import LeanVerify.Correctness
namespace LeanVerify
def alcat_meshInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (alcat_meshExecute alcat_meshInitNode 101 5 true).isSome = true := by decide
example : alcat_meshExecute alcat_meshInitNode 101 5 false = none := by decide
example : alcat_meshExecute { alcat_meshInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
