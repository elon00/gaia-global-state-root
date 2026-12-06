-- Grounded in gaia-global-state-root (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gaia_global_state_rootUnitCostWei : Nat := 100000
def gaia_global_state_rootMaxCap : Nat := 10000
def gaia_global_state_rootDecimals : Nat := 18
inductive GaiaGlobalStateRootErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
