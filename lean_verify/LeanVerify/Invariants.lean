import LeanVerify.Transitions
namespace LeanVerify
def billzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= billzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
