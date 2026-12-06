import LeanVerify.Security
namespace LeanVerify
theorem arctos_hibernation_storage_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : arctos_hibernation_storageMint st amt val = some st') :
    st'.totalSupply <= arctos_hibernation_storageMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold arctos_hibernation_storageMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem arctos_hibernation_storage_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : arctos_hibernation_storageMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold arctos_hibernation_storageMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
