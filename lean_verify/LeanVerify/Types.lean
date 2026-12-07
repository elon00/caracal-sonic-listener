-- Grounded in caracal-sonic-listener (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def caracal_sonic_listenerUnitCostWei : Nat := 100000
def caracal_sonic_listenerMaxCap : Nat := 10000
def caracal_sonic_listenerDecimals : Nat := 18
inductive CaracalSonicListenerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
