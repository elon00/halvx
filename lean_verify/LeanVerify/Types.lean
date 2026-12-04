-- Grounded in halvx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def halvxUnitCostWei : Nat := 1
def halvxMaxCap : Nat := 10000
def halvxDecimals : Nat := 9
inductive HalvxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
