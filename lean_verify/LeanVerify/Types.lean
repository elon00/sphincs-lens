-- Grounded in sphincs-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sphincs_lensUnitCostWei : Nat := 100000
def sphincs_lensMaxCap : Nat := 10000
def sphincs_lensDecimals : Nat := 18
inductive SphincsLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
