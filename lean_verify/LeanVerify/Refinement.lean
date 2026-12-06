import LeanVerify.Correctness
namespace LeanVerify
def wasmx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wasmx_runMint wasmx_runInit 2 (2 * wasmx_runUnitCostWei)).isSome = true := by decide
example : wasmx_runMint { wasmx_runInit with locked := 2 } 1 wasmx_runUnitCostWei = none := by decide
example : wasmx_runAcceptOwner wasmx_runInit 0 = none := by decide
end LeanVerify
