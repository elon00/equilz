import LeanVerify.Correctness
namespace LeanVerify
def equilzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (equilzMint equilzInit 2 (2 * equilzUnitCostWei)).isSome = true := by decide
example : equilzMint { equilzInit with locked := 2 } 1 equilzUnitCostWei = none := by decide
example : equilzAcceptOwner equilzInit 0 = none := by decide
end LeanVerify
