import LeanVerify.Correctness
namespace LeanVerify
def algofeed_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (algofeed_kitMint algofeed_kitInit 2 (2 * algofeed_kitUnitCostWei)).isSome = true := by decide
example : algofeed_kitMint { algofeed_kitInit with locked := 2 } 1 algofeed_kitUnitCostWei = none := by decide
example : algofeed_kitAcceptOwner algofeed_kitInit 0 = none := by decide
end LeanVerify
