import LeanVerify.Correctness
namespace LeanVerify
def logicxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (logicxMint logicxInit 2 (2 * logicxUnitCostWei)).isSome = true := by decide
example : logicxMint { logicxInit with locked := 2 } 1 logicxUnitCostWei = none := by decide
example : logicxAcceptOwner logicxInit 0 = none := by decide
end LeanVerify
