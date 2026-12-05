import LeanVerify.Correctness
namespace LeanVerify
def attestx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (attestx_kitMint attestx_kitInit 2 (2 * attestx_kitUnitCostWei)).isSome = true := by decide
example : attestx_kitMint { attestx_kitInit with locked := 2 } 1 attestx_kitUnitCostWei = none := by decide
example : attestx_kitAcceptOwner attestx_kitInit 0 = none := by decide
end LeanVerify
