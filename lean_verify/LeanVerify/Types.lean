-- Grounded in equilz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def equilzUnitCostWei : Nat := 1
def equilzMaxCap : Nat := 10000
def equilzDecimals : Nat := 9
inductive EquilzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
