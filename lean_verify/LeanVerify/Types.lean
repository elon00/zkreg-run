-- Grounded in zkreg-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zkreg_runUnitCostWei : Nat := 100000
def zkreg_runMaxCap : Nat := 10000
def zkreg_runDecimals : Nat := 18
inductive ZkregRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
