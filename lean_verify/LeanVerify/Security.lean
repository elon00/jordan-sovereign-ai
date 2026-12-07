import LeanVerify.Invariants
namespace LeanVerify
theorem jordan_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : jordan_sovereign_aiExecute st n c sig = none := by
  simp [jordan_sovereign_aiExecute, hP]

theorem jordan_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    jordan_sovereign_aiExecute st n c false = none := by
  simp [jordan_sovereign_aiExecute]

theorem jordan_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : jordan_sovereign_aiExecute st n c sig = none := by
  unfold jordan_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
