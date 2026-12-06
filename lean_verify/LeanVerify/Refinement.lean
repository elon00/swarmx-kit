import LeanVerify.Correctness
namespace LeanVerify
def swarmx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (swarmx_kitMint swarmx_kitInit 2 (2 * swarmx_kitUnitCostWei)).isSome = true := by decide
example : swarmx_kitMint { swarmx_kitInit with locked := 2 } 1 swarmx_kitUnitCostWei = none := by decide
example : swarmx_kitAcceptOwner swarmx_kitInit 0 = none := by decide
end LeanVerify
