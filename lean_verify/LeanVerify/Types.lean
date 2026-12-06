-- Grounded in wasmx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def wasmx_runUnitCostWei : Nat := 100000
def wasmx_runMaxCap : Nat := 10000
def wasmx_runDecimals : Nat := 18
inductive WasmxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
