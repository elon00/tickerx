-- Grounded in tickerx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tickerxUnitCostWei : Nat := 1
def tickerxMaxCap : Nat := 10000
def tickerxDecimals : Nat := 9
inductive TickerxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
