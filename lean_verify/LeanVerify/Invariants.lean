import LeanVerify.Transitions
namespace LeanVerify
def halvxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= halvxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
