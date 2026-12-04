import LeanVerify.Correctness
namespace LeanVerify
def billzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (billzMint billzInit 2 (2 * billzUnitCostWei)).isSome = true := by decide
example : billzMint { billzInit with locked := 2 } 1 billzUnitCostWei = none := by decide
example : billzAcceptOwner billzInit 0 = none := by decide
end LeanVerify
