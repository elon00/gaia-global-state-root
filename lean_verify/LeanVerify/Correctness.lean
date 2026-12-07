import LeanVerify.Security
namespace LeanVerify
theorem gaia_global_state_root_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : gaia_global_state_rootMint st amt val = some st') :
    st'.totalSupply <= gaia_global_state_rootMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold gaia_global_state_rootMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem gaia_global_state_root_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : gaia_global_state_rootMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold gaia_global_state_rootMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
