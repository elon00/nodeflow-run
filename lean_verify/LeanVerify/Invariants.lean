import LeanVerify.Transitions
namespace LeanVerify
def nodeflow_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nodeflow_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
