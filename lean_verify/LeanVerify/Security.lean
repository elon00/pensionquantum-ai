import LeanVerify.Invariants
namespace LeanVerify
theorem pensionquantum_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : pensionquantum_aiExecute st n c sig = none := by
  simp [pensionquantum_aiExecute, hP]

theorem pensionquantum_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    pensionquantum_aiExecute st n c false = none := by
  simp [pensionquantum_aiExecute]

theorem pensionquantum_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : pensionquantum_aiExecute st n c sig = none := by
  unfold pensionquantum_aiExecute
  rw [hSeen]
  simp
end LeanVerify
