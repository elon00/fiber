import LeanVerify.Transitions
namespace LeanVerify
def fiberSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fiberMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
