import LeanVerify.Correctness
namespace LeanVerify
def gaia_global_state_rootInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gaia_global_state_rootMint gaia_global_state_rootInit 2 (2 * gaia_global_state_rootUnitCostWei)).isSome = true := by decide
example : gaia_global_state_rootMint { gaia_global_state_rootInit with locked := 2 } 1 gaia_global_state_rootUnitCostWei = none := by decide
example : gaia_global_state_rootAcceptOwner gaia_global_state_rootInit 0 = none := by decide
end LeanVerify
