import LeanVerify.Correctness
namespace LeanVerify
def gasless_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gasless_runMint gasless_runInit 2 (2 * gasless_runUnitCostWei)).isSome = true := by decide
example : gasless_runMint { gasless_runInit with locked := 2 } 1 gasless_runUnitCostWei = none := by decide
example : gasless_runAcceptOwner gasless_runInit 0 = none := by decide
end LeanVerify
