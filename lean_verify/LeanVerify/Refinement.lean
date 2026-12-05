import LeanVerify.Correctness
namespace LeanVerify
def tickerxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tickerxMint tickerxInit 2 (2 * tickerxUnitCostWei)).isSome = true := by decide
example : tickerxMint { tickerxInit with locked := 2 } 1 tickerxUnitCostWei = none := by decide
example : tickerxAcceptOwner tickerxInit 0 = none := by decide
end LeanVerify
