import LeanVerify.Security
namespace LeanVerify
theorem optogenetic_laser_trigger_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : optogenetic_laser_triggerMint st amt val = some st') :
    st'.totalSupply <= optogenetic_laser_triggerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold optogenetic_laser_triggerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem optogenetic_laser_trigger_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : optogenetic_laser_triggerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold optogenetic_laser_triggerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
