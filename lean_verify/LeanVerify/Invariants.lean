import LeanVerify.Transitions
namespace LeanVerify
def sphincs_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sphincs_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
