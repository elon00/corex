import LeanVerify.Transitions
namespace LeanVerify
def corexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= corexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
