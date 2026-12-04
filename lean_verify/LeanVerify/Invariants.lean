import LeanVerify.Transitions
namespace LeanVerify
def equilzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= equilzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
