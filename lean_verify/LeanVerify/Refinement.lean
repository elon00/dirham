import LeanVerify.Correctness
namespace LeanVerify
def dirhamInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dirhamMint dirhamInit 2 (2 * dirhamUnitCostWei)).isSome = true := by decide
example : dirhamMint { dirhamInit with locked := 2 } 1 dirhamUnitCostWei = none := by decide
example : dirhamAcceptOwner dirhamInit 0 = none := by decide
end LeanVerify
