import LeanVerify.Transitions
namespace LeanVerify
def arctos_hibernation_storageSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= arctos_hibernation_storageMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
