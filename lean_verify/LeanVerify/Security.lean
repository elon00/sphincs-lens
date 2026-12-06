import LeanVerify.Invariants
namespace LeanVerify
theorem sphincs_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sphincs_lensMint st amt val = none := by
  simp [sphincs_lensMint, hLock]

theorem sphincs_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sphincs_lensUnitCostWei) : sphincs_lensMint st amt val = none := by
  unfold sphincs_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem sphincs_lens_zero_owner_rejected (st : ContractState) :
    sphincs_lensAcceptOwner st 0 = none := by
  simp [sphincs_lensAcceptOwner]
end LeanVerify
