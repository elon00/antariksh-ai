import LeanVerify.Invariants
namespace LeanVerify
theorem antariksh_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : antariksh_aiExecute st n c sig = none := by
  simp [antariksh_aiExecute, hP]

theorem antariksh_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    antariksh_aiExecute st n c false = none := by
  simp [antariksh_aiExecute]

theorem antariksh_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : antariksh_aiExecute st n c sig = none := by
  unfold antariksh_aiExecute
  rw [hSeen]
  simp
end LeanVerify
