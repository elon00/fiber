import LeanVerify.Correctness
namespace LeanVerify
def fiberInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fiberMint fiberInit 2 (2 * fiberUnitCostWei)).isSome = true := by decide
example : fiberMint { fiberInit with locked := 2 } 1 fiberUnitCostWei = none := by decide
example : fiberAcceptOwner fiberInit 0 = none := by decide
end LeanVerify
