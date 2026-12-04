import LeanVerify.Transitions
namespace LeanVerify
def dirhamSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dirhamMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
