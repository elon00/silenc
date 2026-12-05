import LeanVerify.Transitions
namespace LeanVerify
def silencSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= silencMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
