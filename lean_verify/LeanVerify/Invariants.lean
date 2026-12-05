import LeanVerify.Transitions
namespace LeanVerify
def theraxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= theraxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
