import LeanVerify.Invariants
namespace LeanVerify
theorem bosnia_herzegovina_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : bosnia_herzegovina_sovereign_aiExecute st n c sig = none := by
  simp [bosnia_herzegovina_sovereign_aiExecute, hP]

theorem bosnia_herzegovina_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    bosnia_herzegovina_sovereign_aiExecute st n c false = none := by
  simp [bosnia_herzegovina_sovereign_aiExecute]

theorem bosnia_herzegovina_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : bosnia_herzegovina_sovereign_aiExecute st n c sig = none := by
  unfold bosnia_herzegovina_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
