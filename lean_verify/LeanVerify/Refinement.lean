import LeanVerify.Correctness
namespace LeanVerify
def optogenetic_laser_triggerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (optogenetic_laser_triggerMint optogenetic_laser_triggerInit 2 (2 * optogenetic_laser_triggerUnitCostWei)).isSome = true := by decide
example : optogenetic_laser_triggerMint { optogenetic_laser_triggerInit with locked := 2 } 1 optogenetic_laser_triggerUnitCostWei = none := by decide
example : optogenetic_laser_triggerAcceptOwner optogenetic_laser_triggerInit 0 = none := by decide
end LeanVerify
