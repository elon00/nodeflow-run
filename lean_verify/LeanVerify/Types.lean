-- Grounded in nodeflow-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nodeflow_runUnitCostWei : Nat := 100000
def nodeflow_runMaxCap : Nat := 10000
def nodeflow_runDecimals : Nat := 18
inductive NodeflowRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
