import LeanVerify.Transitions
namespace LeanVerify
def conway_automaton_coreSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= conway_automaton_coreMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
