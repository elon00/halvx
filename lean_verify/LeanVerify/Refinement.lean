import LeanVerify.Correctness
namespace LeanVerify
def halvxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (halvxMint halvxInit 2 (2 * halvxUnitCostWei)).isSome = true := by decide
example : halvxMint { halvxInit with locked := 2 } 1 halvxUnitCostWei = none := by decide
example : halvxAcceptOwner halvxInit 0 = none := by decide
end LeanVerify
