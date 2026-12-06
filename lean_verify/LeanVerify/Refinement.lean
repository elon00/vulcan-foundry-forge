import LeanVerify.Correctness
namespace LeanVerify
def vulcan_foundry_forgeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (vulcan_foundry_forgeMint vulcan_foundry_forgeInit 2 (2 * vulcan_foundry_forgeUnitCostWei)).isSome = true := by decide
example : vulcan_foundry_forgeMint { vulcan_foundry_forgeInit with locked := 2 } 1 vulcan_foundry_forgeUnitCostWei = none := by decide
example : vulcan_foundry_forgeAcceptOwner vulcan_foundry_forgeInit 0 = none := by decide
end LeanVerify
