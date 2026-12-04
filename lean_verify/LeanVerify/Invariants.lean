import LeanVerify.Transitions
namespace LeanVerify
def psalmSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= psalmMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
