import LeanVerify.Transitions
namespace LeanVerify
def gasless_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gasless_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
