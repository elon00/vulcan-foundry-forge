import LeanVerify.Security
namespace LeanVerify
theorem vulcan_foundry_forge_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : vulcan_foundry_forgeMint st amt val = some st') :
    st'.totalSupply <= vulcan_foundry_forgeMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold vulcan_foundry_forgeMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem vulcan_foundry_forge_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : vulcan_foundry_forgeMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold vulcan_foundry_forgeMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
