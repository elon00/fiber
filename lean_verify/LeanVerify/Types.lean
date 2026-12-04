-- Grounded in fiber (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fiberUnitCostWei : Nat := 1
def fiberMaxCap : Nat := 10000
def fiberDecimals : Nat := 9
inductive FiberErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
