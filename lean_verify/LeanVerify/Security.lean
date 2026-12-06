import LeanVerify.Invariants
namespace LeanVerify
theorem gaia_global_state_root_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gaia_global_state_rootMint st amt val = none := by
  simp [gaia_global_state_rootMint, hLock]

theorem gaia_global_state_root_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gaia_global_state_rootUnitCostWei) : gaia_global_state_rootMint st amt val = none := by
  unfold gaia_global_state_rootMint
  simp [Nat.not_le_of_lt hUnder]

theorem gaia_global_state_root_zero_owner_rejected (st : ContractState) :
    gaia_global_state_rootAcceptOwner st 0 = none := by
  simp [gaia_global_state_rootAcceptOwner]
end LeanVerify
