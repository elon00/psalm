import LeanVerify.Correctness
namespace LeanVerify
def psalmInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (psalmMint psalmInit 2 (2 * psalmUnitCostWei)).isSome = true := by decide
example : psalmMint { psalmInit with locked := 2 } 1 psalmUnitCostWei = none := by decide
example : psalmAcceptOwner psalmInit 0 = none := by decide
end LeanVerify
