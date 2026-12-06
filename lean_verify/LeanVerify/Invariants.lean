import LeanVerify.Transitions
namespace LeanVerify
def sablierx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sablierx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
