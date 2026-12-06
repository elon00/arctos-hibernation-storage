-- Grounded in arctos-hibernation-storage (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def arctos_hibernation_storageUnitCostWei : Nat := 100000
def arctos_hibernation_storageMaxCap : Nat := 10000
def arctos_hibernation_storageDecimals : Nat := 18
inductive ArctosHibernationStorageErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
