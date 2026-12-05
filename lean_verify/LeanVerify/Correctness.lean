import LeanVerify.Security
namespace LeanVerify
theorem alcat_mesh_exec_preserves_quota (st st' : NodeGuardState) (n c : Nat) (sig : Bool)
    (hOk : alcat_meshExecute st n c sig = some st') :
    alcat_meshWithinQuota st' ∧ st'.spent = st.spent + c := by
  unfold alcat_meshExecute at hOk
  split at hOk
  · contradiction
  · rename_i hCond
    simp only [Bool.or_eq_true, Bool.not_eq_true', decide_eq_true_eq, not_or] at hCond
    injection hOk with hEq
    subst hEq
    exact ⟨Nat.le_of_not_lt hCond.2, rfl⟩
end LeanVerify
