-- Grounded in reputex-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def reputex_gateUnitCostWei : Nat := 100000
def reputex_gateMaxCap : Nat := 10000
def reputex_gateDecimals : Nat := 18
inductive ReputexGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
