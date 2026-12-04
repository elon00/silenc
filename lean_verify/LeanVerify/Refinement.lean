import LeanVerify.Correctness
namespace LeanVerify
def silencInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (silencMint silencInit 2 (2 * silencUnitCostWei)).isSome = true := by decide
example : silencMint { silencInit with locked := 2 } 1 silencUnitCostWei = none := by decide
example : silencAcceptOwner silencInit 0 = none := by decide
end LeanVerify
