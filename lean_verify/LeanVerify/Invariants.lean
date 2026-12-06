import LeanVerify.Transitions
namespace LeanVerify
def vulcan_foundry_forgeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= vulcan_foundry_forgeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
