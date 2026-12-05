-- Grounded in gasless-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gasless_runUnitCostWei : Nat := 100000
def gasless_runMaxCap : Nat := 10000
def gasless_runDecimals : Nat := 18
inductive GaslessRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
