import LeanVerify.Correctness
namespace LeanVerify
def remedxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (remedxMint remedxInit 2 (2 * remedxUnitCostWei)).isSome = true := by decide
example : remedxMint { remedxInit with locked := 2 } 1 remedxUnitCostWei = none := by decide
example : remedxAcceptOwner remedxInit 0 = none := by decide
end LeanVerify
