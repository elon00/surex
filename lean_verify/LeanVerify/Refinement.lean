import LeanVerify.Correctness
namespace LeanVerify
def surexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (surexMint surexInit 2 (2 * surexUnitCostWei)).isSome = true := by decide
example : surexMint { surexInit with locked := 2 } 1 surexUnitCostWei = none := by decide
example : surexAcceptOwner surexInit 0 = none := by decide
end LeanVerify
