import LeanVerify.Invariants
namespace LeanVerify
theorem tickerx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tickerxMint st amt val = none := by
  simp [tickerxMint, hLock]

theorem tickerx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tickerxUnitCostWei) : tickerxMint st amt val = none := by
  unfold tickerxMint
  simp [Nat.not_le_of_lt hUnder]

theorem tickerx_zero_owner_rejected (st : ContractState) :
    tickerxAcceptOwner st 0 = none := by
  simp [tickerxAcceptOwner]
end LeanVerify
