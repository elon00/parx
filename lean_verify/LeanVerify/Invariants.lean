import LeanVerify.Transitions
namespace LeanVerify
def parxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= parxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
