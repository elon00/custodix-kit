import LeanVerify.Correctness
namespace LeanVerify
def custodix_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (custodix_kitMint custodix_kitInit 2 (2 * custodix_kitUnitCostWei)).isSome = true := by decide
example : custodix_kitMint { custodix_kitInit with locked := 2 } 1 custodix_kitUnitCostWei = none := by decide
example : custodix_kitAcceptOwner custodix_kitInit 0 = none := by decide
end LeanVerify
