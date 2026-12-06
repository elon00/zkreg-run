import LeanVerify.Correctness
namespace LeanVerify
def zkreg_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zkreg_runMint zkreg_runInit 2 (2 * zkreg_runUnitCostWei)).isSome = true := by decide
example : zkreg_runMint { zkreg_runInit with locked := 2 } 1 zkreg_runUnitCostWei = none := by decide
example : zkreg_runAcceptOwner zkreg_runInit 0 = none := by decide
end LeanVerify
