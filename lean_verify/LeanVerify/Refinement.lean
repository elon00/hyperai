import LeanVerify.Correctness
namespace LeanVerify
def hyperaiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hyperaiMint hyperaiInit 2 (2 * hyperaiUnitCostWei)).isSome = true := by decide
example : hyperaiMint { hyperaiInit with locked := 2 } 1 hyperaiUnitCostWei = none := by decide
example : hyperaiAcceptOwner hyperaiInit 0 = none := by decide
end LeanVerify
