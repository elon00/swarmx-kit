import LeanVerify.Transitions
namespace LeanVerify
def swarmx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= swarmx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
