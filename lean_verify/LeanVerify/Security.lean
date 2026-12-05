import LeanVerify.Invariants
namespace LeanVerify
theorem nodeflow_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nodeflow_runMint st amt val = none := by
  simp [nodeflow_runMint, hLock]

theorem nodeflow_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nodeflow_runUnitCostWei) : nodeflow_runMint st amt val = none := by
  unfold nodeflow_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem nodeflow_run_zero_owner_rejected (st : ContractState) :
    nodeflow_runAcceptOwner st 0 = none := by
  simp [nodeflow_runAcceptOwner]
end LeanVerify
