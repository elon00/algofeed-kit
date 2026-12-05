-- Grounded in algofeed-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def algofeed_kitUnitCostWei : Nat := 100000
def algofeed_kitMaxCap : Nat := 10000
def algofeed_kitDecimals : Nat := 18
inductive AlgofeedKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
