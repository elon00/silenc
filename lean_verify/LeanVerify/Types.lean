-- Grounded in silenc (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def silencUnitCostWei : Nat := 1
def silencMaxCap : Nat := 10000
def silencDecimals : Nat := 9
inductive SilencErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
