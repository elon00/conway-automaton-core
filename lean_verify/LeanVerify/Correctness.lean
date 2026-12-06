import LeanVerify.Security
namespace LeanVerify
theorem conway_automaton_core_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : conway_automaton_coreMint st amt val = some st') :
    st'.totalSupply <= conway_automaton_coreMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold conway_automaton_coreMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem conway_automaton_core_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : conway_automaton_coreMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold conway_automaton_coreMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
