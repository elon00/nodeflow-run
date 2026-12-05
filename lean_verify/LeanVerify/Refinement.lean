import LeanVerify.Correctness
namespace LeanVerify
def nodeflow_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nodeflow_runMint nodeflow_runInit 2 (2 * nodeflow_runUnitCostWei)).isSome = true := by decide
example : nodeflow_runMint { nodeflow_runInit with locked := 2 } 1 nodeflow_runUnitCostWei = none := by decide
example : nodeflow_runAcceptOwner nodeflow_runInit 0 = none := by decide
end LeanVerify
