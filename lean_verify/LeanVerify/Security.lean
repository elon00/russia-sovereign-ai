import LeanVerify.Invariants
namespace LeanVerify
theorem russia_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : russia_sovereign_aiExecute st n c sig = none := by
  simp [russia_sovereign_aiExecute, hP]

theorem russia_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    russia_sovereign_aiExecute st n c false = none := by
  simp [russia_sovereign_aiExecute]

theorem russia_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : russia_sovereign_aiExecute st n c sig = none := by
  unfold russia_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
