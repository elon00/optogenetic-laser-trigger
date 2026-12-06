import LeanVerify.Invariants
namespace LeanVerify
theorem optogenetic_laser_trigger_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : optogenetic_laser_triggerMint st amt val = none := by
  simp [optogenetic_laser_triggerMint, hLock]

theorem optogenetic_laser_trigger_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * optogenetic_laser_triggerUnitCostWei) : optogenetic_laser_triggerMint st amt val = none := by
  unfold optogenetic_laser_triggerMint
  simp [Nat.not_le_of_lt hUnder]

theorem optogenetic_laser_trigger_zero_owner_rejected (st : ContractState) :
    optogenetic_laser_triggerAcceptOwner st 0 = none := by
  simp [optogenetic_laser_triggerAcceptOwner]
end LeanVerify
