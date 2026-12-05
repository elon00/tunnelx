import LeanVerify.Correctness
namespace LeanVerify
def tunnelxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tunnelxMint tunnelxInit 2 (2 * tunnelxUnitCostWei)).isSome = true := by decide
example : tunnelxMint { tunnelxInit with locked := 2 } 1 tunnelxUnitCostWei = none := by decide
example : tunnelxAcceptOwner tunnelxInit 0 = none := by decide
end LeanVerify
