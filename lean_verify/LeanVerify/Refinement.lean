import LeanVerify.Correctness
namespace LeanVerify
def sphincs_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sphincs_lensMint sphincs_lensInit 2 (2 * sphincs_lensUnitCostWei)).isSome = true := by decide
example : sphincs_lensMint { sphincs_lensInit with locked := 2 } 1 sphincs_lensUnitCostWei = none := by decide
example : sphincs_lensAcceptOwner sphincs_lensInit 0 = none := by decide
end LeanVerify
