import LeanVerify.Transitions
namespace LeanVerify
def logicxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= logicxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
