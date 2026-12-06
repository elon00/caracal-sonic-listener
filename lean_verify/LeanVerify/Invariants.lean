import LeanVerify.Transitions
namespace LeanVerify
def caracal_sonic_listenerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= caracal_sonic_listenerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
