import LeanVerify.Invariants
namespace LeanVerify
theorem keyguard_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : keyguard_lensMint st amt val = none := by
  simp [keyguard_lensMint, hLock]

theorem keyguard_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * keyguard_lensUnitCostWei) : keyguard_lensMint st amt val = none := by
  unfold keyguard_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem keyguard_lens_zero_owner_rejected (st : ContractState) :
    keyguard_lensAcceptOwner st 0 = none := by
  simp [keyguard_lensAcceptOwner]
end LeanVerify
