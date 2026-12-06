-- Grounded in conway-automaton-core (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def conway_automaton_coreUnitCostWei : Nat := 100000
def conway_automaton_coreMaxCap : Nat := 10000
def conway_automaton_coreDecimals : Nat := 18
inductive ConwayAutomatonCoreErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
