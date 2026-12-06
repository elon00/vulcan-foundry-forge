import LeanVerify.State
namespace LeanVerify
def vulcan_foundry_forgeMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * vulcan_foundry_forgeUnitCostWei then none
  else if st.totalSupply + amount > vulcan_foundry_forgeMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def vulcan_foundry_forgeAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
