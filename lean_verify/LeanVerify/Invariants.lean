import LeanVerify.Transitions
namespace LeanVerify
def attestx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= attestx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
