import LeanVerify.Transitions
namespace LeanVerify
def keyguard_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= keyguard_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
