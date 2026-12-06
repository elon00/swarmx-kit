-- Grounded in swarmx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def swarmx_kitUnitCostWei : Nat := 100000
def swarmx_kitMaxCap : Nat := 10000
def swarmx_kitDecimals : Nat := 18
inductive SwarmxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
