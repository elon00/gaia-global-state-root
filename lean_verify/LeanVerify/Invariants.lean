import LeanVerify.Transitions
namespace LeanVerify
def gaia_global_state_rootSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gaia_global_state_rootMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
