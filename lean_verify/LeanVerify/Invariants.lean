import LeanVerify.Transitions
namespace LeanVerify
def modulaiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= modulaiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
