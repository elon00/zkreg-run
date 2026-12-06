import LeanVerify.Transitions
namespace LeanVerify
def zkreg_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zkreg_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
