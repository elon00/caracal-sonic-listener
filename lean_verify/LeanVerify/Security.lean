import LeanVerify.Invariants
namespace LeanVerify
theorem caracal_sonic_listener_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : caracal_sonic_listenerMint st amt val = none := by
  simp [caracal_sonic_listenerMint, hLock]

theorem caracal_sonic_listener_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * caracal_sonic_listenerUnitCostWei) : caracal_sonic_listenerMint st amt val = none := by
  unfold caracal_sonic_listenerMint
  simp [Nat.not_le_of_lt hUnder]

theorem caracal_sonic_listener_zero_owner_rejected (st : ContractState) :
    caracal_sonic_listenerAcceptOwner st 0 = none := by
  simp [caracal_sonic_listenerAcceptOwner]
end LeanVerify
