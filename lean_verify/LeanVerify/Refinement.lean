import LeanVerify.Correctness
namespace LeanVerify
def caracal_sonic_listenerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (caracal_sonic_listenerMint caracal_sonic_listenerInit 2 (2 * caracal_sonic_listenerUnitCostWei)).isSome = true := by decide
example : caracal_sonic_listenerMint { caracal_sonic_listenerInit with locked := 2 } 1 caracal_sonic_listenerUnitCostWei = none := by decide
example : caracal_sonic_listenerAcceptOwner caracal_sonic_listenerInit 0 = none := by decide
end LeanVerify
