-- Grounded in vulcan-foundry-forge (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def vulcan_foundry_forgeUnitCostWei : Nat := 100000
def vulcan_foundry_forgeMaxCap : Nat := 10000
def vulcan_foundry_forgeDecimals : Nat := 18
inductive VulcanFoundryForgeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
