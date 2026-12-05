import LeanVerify.Correctness
namespace LeanVerify
def keyguard_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (keyguard_lensMint keyguard_lensInit 2 (2 * keyguard_lensUnitCostWei)).isSome = true := by decide
example : keyguard_lensMint { keyguard_lensInit with locked := 2 } 1 keyguard_lensUnitCostWei = none := by decide
example : keyguard_lensAcceptOwner keyguard_lensInit 0 = none := by decide
end LeanVerify
