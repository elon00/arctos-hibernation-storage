import LeanVerify.Invariants
namespace LeanVerify
theorem arctos_hibernation_storage_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : arctos_hibernation_storageMint st amt val = none := by
  simp [arctos_hibernation_storageMint, hLock]

theorem arctos_hibernation_storage_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * arctos_hibernation_storageUnitCostWei) : arctos_hibernation_storageMint st amt val = none := by
  unfold arctos_hibernation_storageMint
  simp [Nat.not_le_of_lt hUnder]

theorem arctos_hibernation_storage_zero_owner_rejected (st : ContractState) :
    arctos_hibernation_storageAcceptOwner st 0 = none := by
  simp [arctos_hibernation_storageAcceptOwner]
end LeanVerify
