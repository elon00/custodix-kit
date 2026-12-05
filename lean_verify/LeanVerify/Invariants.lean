import LeanVerify.Transitions
namespace LeanVerify
def custodix_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= custodix_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
