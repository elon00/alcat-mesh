import LeanVerify.Invariants
namespace LeanVerify
theorem alcat_mesh_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : alcat_meshExecute st n c sig = none := by
  simp [alcat_meshExecute, hP]

theorem alcat_mesh_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    alcat_meshExecute st n c false = none := by
  simp [alcat_meshExecute]

theorem alcat_mesh_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : alcat_meshExecute st n c sig = none := by
  unfold alcat_meshExecute
  rw [hSeen]
  simp
end LeanVerify
