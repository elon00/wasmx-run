import LeanVerify.Transitions
namespace LeanVerify
def wasmx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wasmx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
