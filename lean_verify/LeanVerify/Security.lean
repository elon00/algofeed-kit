import LeanVerify.Invariants
namespace LeanVerify
theorem algofeed_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : algofeed_kitMint st amt val = none := by
  simp [algofeed_kitMint, hLock]

theorem algofeed_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * algofeed_kitUnitCostWei) : algofeed_kitMint st amt val = none := by
  unfold algofeed_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem algofeed_kit_zero_owner_rejected (st : ContractState) :
    algofeed_kitAcceptOwner st 0 = none := by
  simp [algofeed_kitAcceptOwner]
end LeanVerify
