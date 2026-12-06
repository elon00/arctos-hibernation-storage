import LeanVerify.State
namespace LeanVerify
def arctos_hibernation_storageMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * arctos_hibernation_storageUnitCostWei then none
  else if st.totalSupply + amount > arctos_hibernation_storageMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def arctos_hibernation_storageAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
