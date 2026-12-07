import LeanVerify.Correctness
namespace LeanVerify
def conway_automaton_coreInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (conway_automaton_coreMint conway_automaton_coreInit 2 (2 * conway_automaton_coreUnitCostWei)).isSome = true := by decide
example : conway_automaton_coreMint { conway_automaton_coreInit with locked := 2 } 1 conway_automaton_coreUnitCostWei = none := by decide
example : conway_automaton_coreAcceptOwner conway_automaton_coreInit 0 = none := by decide
end LeanVerify
