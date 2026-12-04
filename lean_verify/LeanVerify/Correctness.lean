import LeanVerify.Security
namespace LeanVerify
theorem billz_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : billzMint st amt val = some st') :
    st'.totalSupply <= billzMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold billzMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem billz_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : billzMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold billzMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
