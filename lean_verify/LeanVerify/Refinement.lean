import LeanVerify.Correctness
namespace LeanVerify
def arctos_hibernation_storageInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (arctos_hibernation_storageMint arctos_hibernation_storageInit 2 (2 * arctos_hibernation_storageUnitCostWei)).isSome = true := by decide
example : arctos_hibernation_storageMint { arctos_hibernation_storageInit with locked := 2 } 1 arctos_hibernation_storageUnitCostWei = none := by decide
example : arctos_hibernation_storageAcceptOwner arctos_hibernation_storageInit 0 = none := by decide
end LeanVerify
