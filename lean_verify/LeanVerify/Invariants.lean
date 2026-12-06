import LeanVerify.Transitions
namespace LeanVerify
def reputex_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= reputex_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
