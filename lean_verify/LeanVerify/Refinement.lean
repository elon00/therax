import LeanVerify.Correctness
namespace LeanVerify
def theraxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (theraxMint theraxInit 2 (2 * theraxUnitCostWei)).isSome = true := by decide
example : theraxMint { theraxInit with locked := 2 } 1 theraxUnitCostWei = none := by decide
example : theraxAcceptOwner theraxInit 0 = none := by decide
end LeanVerify
