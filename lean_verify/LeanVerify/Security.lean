import LeanVerify.Invariants
namespace LeanVerify
theorem coalprovenance_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : coalprovenance_aiExecute st n c sig = none := by
  simp [coalprovenance_aiExecute, hP]

theorem coalprovenance_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    coalprovenance_aiExecute st n c false = none := by
  simp [coalprovenance_aiExecute]

theorem coalprovenance_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : coalprovenance_aiExecute st n c sig = none := by
  unfold coalprovenance_aiExecute
  rw [hSeen]
  simp
end LeanVerify
