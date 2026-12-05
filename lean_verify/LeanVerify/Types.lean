-- Grounded in keyguard-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def keyguard_lensUnitCostWei : Nat := 100000
def keyguard_lensMaxCap : Nat := 10000
def keyguard_lensDecimals : Nat := 18
inductive KeyguardLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
