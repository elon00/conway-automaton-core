import LeanVerify.Invariants
namespace LeanVerify
theorem conway_automaton_core_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : conway_automaton_coreMint st amt val = none := by
  simp [conway_automaton_coreMint, hLock]

theorem conway_automaton_core_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * conway_automaton_coreUnitCostWei) : conway_automaton_coreMint st amt val = none := by
  unfold conway_automaton_coreMint
  simp [Nat.not_le_of_lt hUnder]

theorem conway_automaton_core_zero_owner_rejected (st : ContractState) :
    conway_automaton_coreAcceptOwner st 0 = none := by
  simp [conway_automaton_coreAcceptOwner]
end LeanVerify
