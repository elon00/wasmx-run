import LeanVerify.Invariants
namespace LeanVerify
theorem wasmx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wasmx_runMint st amt val = none := by
  simp [wasmx_runMint, hLock]

theorem wasmx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wasmx_runUnitCostWei) : wasmx_runMint st amt val = none := by
  unfold wasmx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem wasmx_run_zero_owner_rejected (st : ContractState) :
    wasmx_runAcceptOwner st 0 = none := by
  simp [wasmx_runAcceptOwner]
end LeanVerify
