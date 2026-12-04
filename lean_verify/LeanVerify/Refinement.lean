import LeanVerify.Correctness
namespace LeanVerify
def modulaiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (modulaiMint modulaiInit 2 (2 * modulaiUnitCostWei)).isSome = true := by decide
example : modulaiMint { modulaiInit with locked := 2 } 1 modulaiUnitCostWei = none := by decide
example : modulaiAcceptOwner modulaiInit 0 = none := by decide
end LeanVerify
