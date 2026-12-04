import LeanVerify.Transitions
namespace LeanVerify
def remedxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= remedxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
