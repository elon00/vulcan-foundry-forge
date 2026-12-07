import LeanVerify.Invariants
namespace LeanVerify
theorem vulcan_foundry_forge_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : vulcan_foundry_forgeMint st amt val = none := by
  simp [vulcan_foundry_forgeMint, hLock]

theorem vulcan_foundry_forge_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * vulcan_foundry_forgeUnitCostWei) : vulcan_foundry_forgeMint st amt val = none := by
  unfold vulcan_foundry_forgeMint
  simp [Nat.not_le_of_lt hUnder]

theorem vulcan_foundry_forge_zero_owner_rejected (st : ContractState) :
    vulcan_foundry_forgeAcceptOwner st 0 = none := by
  simp [vulcan_foundry_forgeAcceptOwner]
end LeanVerify
