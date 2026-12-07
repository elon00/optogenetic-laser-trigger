-- Grounded in optogenetic-laser-trigger (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def optogenetic_laser_triggerUnitCostWei : Nat := 100000
def optogenetic_laser_triggerMaxCap : Nat := 10000
def optogenetic_laser_triggerDecimals : Nat := 18
inductive OptogeneticLaserTriggerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
