import LeanVerify.Correctness
namespace LeanVerify
def corexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (corexMint corexInit 2 (2 * corexUnitCostWei)).isSome = true := by decide
example : corexMint { corexInit with locked := 2 } 1 corexUnitCostWei = none := by decide
example : corexAcceptOwner corexInit 0 = none := by decide
end LeanVerify
