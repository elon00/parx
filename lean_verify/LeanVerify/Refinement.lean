import LeanVerify.Correctness
namespace LeanVerify
def parxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (parxMint parxInit 2 (2 * parxUnitCostWei)).isSome = true := by decide
example : parxMint { parxInit with locked := 2 } 1 parxUnitCostWei = none := by decide
example : parxAcceptOwner parxInit 0 = none := by decide
end LeanVerify
