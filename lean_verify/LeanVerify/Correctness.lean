import LeanVerify.Security
namespace LeanVerify
theorem league_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : leagueMint st amt val = some st') :
    st'.totalSupply <= leagueMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold leagueMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem league_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : leagueMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold leagueMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
