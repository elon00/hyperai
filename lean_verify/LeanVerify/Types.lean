-- Grounded in hyperai (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hyperaiUnitCostWei : Nat := 1
def hyperaiMaxCap : Nat := 10000
def hyperaiDecimals : Nat := 9
inductive HyperaiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
