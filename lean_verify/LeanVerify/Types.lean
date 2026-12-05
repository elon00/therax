-- Grounded in therax (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def theraxUnitCostWei : Nat := 1
def theraxMaxCap : Nat := 10000
def theraxDecimals : Nat := 9
inductive TheraxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
