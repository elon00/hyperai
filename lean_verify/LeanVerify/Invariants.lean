import LeanVerify.Transitions
namespace LeanVerify
def hyperaiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hyperaiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
