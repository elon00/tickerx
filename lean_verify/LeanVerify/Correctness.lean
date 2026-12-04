import LeanVerify.Security
namespace LeanVerify
theorem tickerx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : tickerxMint st amt val = some st') :
    st'.totalSupply <= tickerxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold tickerxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem tickerx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : tickerxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold tickerxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
